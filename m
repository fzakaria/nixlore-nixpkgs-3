From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: john: missing "binaries"
Date: Fri, 29 Dec 2017 23:34:08 +0000
Message-ID: <33190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33190
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
@danielfullmer  with john-jumbo some binary are not installed. For example, unshadow is missing.
However, john behaves like busybox, so just `ln -s $(which john) ./unshadow` creates a working unshadow command. Shouln't this, as long as other binaries, be available?

(OT: I'm tagging you @danielfullmer  as you are the latest one who changed this package. the meta maintainer is @offline, could you add/replace him?)

Thanks, Nicolò

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33190
