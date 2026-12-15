## Addressing PR feedback

* Address each piece of feedback in its own commit. If grouping several pieces seems reasonable, say so and wait for my approval before grouping them.
* Before starting on a piece of feedback, say which one you're going to address.
* Let me review each change, and print a draft of the commit message for approval, before committing.

## Commit authorship

* Make Claude the author of every commit you create, and leave me as the committer: run `git commit --author="Claude <noreply@anthropic.com>"`, and let git take the committer from my git config.
* Don't add a `Co-Authored-By` trailer, since Claude is already the author.
