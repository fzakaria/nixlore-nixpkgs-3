From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] curl: update to version 7.31.0
Date: Wed, 26 Jun 2013 05:22:46 +0000
Message-ID: <678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/678
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curl recently fixed a security vulnerability (CVE-2013-2174).

The curl website considers the vulnerability relatively mild [0].

I haven't tested this yet; I just started re-building everything.

[0] http://curl.haxx.se/docs/adv_20130622.html

I am providing this patch to you under an open source license.  Because I have done this work with my own personal resources, the license you receive to my code is from me and not from my employer (Facebook).

Since I'm not sure what licence nixpgs uses, I release all patches attached to this pull request under the CC0 licence; feel free to include them anywhere at all and with any modifications.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/678
base-commit: 83ec7aa92fab68b44f6e8a27b7398c19e49a307d
