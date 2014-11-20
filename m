From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new package: xwayland
Date: Thu, 20 Nov 2014 10:08:17 +0000
Message-ID: <5061.c63786373@nixpkgs.nixlore.dev>
In-Reply-To: <5061@nixpkgs.nixlore.dev>
References: <5061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5061#issuecomment-63786373
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I would expect that almost all people using weston will want to have xwayland (for the next few years). It would be nice if that didn't need handling `~/.config/*`; perhaps solution at nixos-level would be best.
