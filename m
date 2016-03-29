From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mfi: init at 2.1.11
Date: Tue, 29 Mar 2016 12:47:59 +0000
Message-ID: <14297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14297
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ubiquiti mFi Controller daemon. I had to resurrect old versions of mongodb and v8 to get this to run. The newer ones break the services in this package. I've reported the issues upstream.

Potential issues:
- The nixos module was based heavily off of the unifi one. Would it be wise to reuse some of that config?
- Should this service share the unifi uid?
- Changes to resurrected files are untracked because there was no rename from default.nix . Help me do this better in git. If there is a way, I don't know it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14297
base-commit: f1beff232dc734e909f089f79b630420b20e795a
