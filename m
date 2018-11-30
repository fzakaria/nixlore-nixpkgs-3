From: "cyounkins-bot" <cyounkins-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix broken Gmane URLs
Date: Fri, 30 Nov 2018 01:19:10 +0000
Message-ID: <51260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51260
X-GitHub-Login: cyounkins-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an automated pull request to fix broken Gmane URLs.

  Here's what I did:
  First I searched for Gmane URLs in your repo. For each Gmane URL, I checked if the content was available at the URL. For URLs where the content was not available, I first checked the `article` subdomain of Gmane, which has some content not available on the `thread` and `comments` subdomains.

  If the content wasn't anywhere on Gmane's web interface, I resolved the URL to a [Message-ID](https://en.wikipedia.org/wiki/Message-ID) via the Gmane NNTP interface and tried to find the Message-ID on other mailing list archivers. I checked `mail-archive.com`, then `marc.info`, then `lists.debian.org` and so on.

  If a new URL was found, I replaced it in this pull request. If the content wasn't found, I left the link alone.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51260
base-commit: 1cd300e57b35b5e075a56ba9bea348f209620191
