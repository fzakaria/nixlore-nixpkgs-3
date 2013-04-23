From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Lighttpd: Enable SSL
Date: Tue, 23 Apr 2013 11:31:09 +0000
Message-ID: <484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this patch support for SSL is compiled into lighttpd.

IMO encryption is in most use cases important, therefore SSL support should be build in. This would simplify the setup of a standard web application a lot.

SSL support of lighttpd is documented at  http://redmine.lighttpd.net/projects/1/wiki/Docs_SSL

---
GitHub: https://github.com/NixOS/nixpkgs/pull/484
base-commit: cddad771c5c02ad0c226290ca3ad8475c258428f
