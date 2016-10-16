From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Was exercism dropped from nixpkgs?
Date: Sun, 16 Oct 2016 18:49:14 +0000
Message-ID: <19597.c254065800@nixpkgs.nixlore.dev>
In-Reply-To: <19597@nixpkgs.nixlore.dev>
References: <19597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19597#issuecomment-254065800
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed! For some reason it did not appear in `pkgs/top-level/all-packages.nix` and thus was forgotten from this pull request. Not being a Go developer myself, I'm not sure how I could restore it properly.
