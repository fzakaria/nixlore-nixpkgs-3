From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gvfs-mount fails
Date: Mon, 06 Aug 2018 23:13:07 +0000
Message-ID: <12302.c410881640@nixpkgs.nixlore.dev>
In-Reply-To: <12302@nixpkgs.nixlore.dev>
References: <12302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12302#issuecomment-410881640
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gvfs-mount ftp://ftp.gnu.org/` asks me for password so this is probably fixed. Also gvfs-mount is deprecated, if you can still reproduce with `gio mount`, please re-open.
