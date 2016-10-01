From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improve guidelines for commit messages
Date: Sat, 01 Oct 2016 11:30:03 +0000
Message-ID: <19126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19126
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Nixpkgs already has some guidelines how to write commit messages in CONTRIBUTING.md.
It describes how to structure the message.

Most commits follow this guideline which is very good.
However one Problem is that many people do really good changes in their commit but for somebody not directly involved it is really hard to understand why.

In my opinion it's very important to have this "why" in the commit message, especially if the project has many collaborators of various degree of involvement. One project I found to do this very well is [OpenEmbedded](https://github.com/openembedded/openembedded-core/commit/9e9875fc19df6b924aa7f9d06e7b4e07222d0799).

I propose to add a section to CONTRIBUTING.md that encourages to explain a bit more why the changes were made. Maintainers should then encourage people to follow this guidelines when reviewing PRs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19126
