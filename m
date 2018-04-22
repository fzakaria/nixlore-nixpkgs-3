From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networkd: fails non-deterministically with predictable interface names
Date: Sun, 22 Apr 2018 09:11:00 +0000
Message-ID: <39069.c383366932@nixpkgs.nixlore.dev>
In-Reply-To: <39069@nixpkgs.nixlore.dev>
References: <39069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39069#issuecomment-383366932
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by applying predictable interface names in stage 1 already.
