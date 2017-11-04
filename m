From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdm: 1.8 -> 1.9.0.20170124
Date: Sat, 04 Nov 2017 11:28:47 +0000
Message-ID: <31238.c341889675@nixpkgs.nixlore.dev>
In-Reply-To: <31238@nixpkgs.nixlore.dev>
References: <31238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31238#issuecomment-341889675
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: homepage change: let the evidence be here http://web.archive.org/web/20160314114153/https://sourceforge.net/projects/fdm/ (Arch, Suckless, Homebrew agree)

Re: using a fresher commit as release: OK, multiple use-after-free fixed sound like a good idea to include.

Re: versioning: I would call that `1.9.0.20170124` or maybe `1.9.0.20170124.cae4ea3`. Rationale: future updates should make it clear which version is newer, and we cannot completely exclude `1.9.1` (although it is not too likely, I agree).

Re: flags: yes, this define was probably a quick fix for an old problem.
