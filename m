From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Thu, 02 May 2019 09:42:14 +0000
Message-ID: <56265.c488612500@nixpkgs.nixlore.dev>
In-Reply-To: <56265@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#issuecomment-488612500
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra, can you shed some light on the exact issue that https://github.com/NixOS/systemd/commit/d046688224cfc49a584bda0415b710d90649ab52 was working around?

If it is indeed cryptfiles referenced in fstab as I guessed, would adding `_netdev` to the fstab options be a viable alternative?
