From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs Upstream Dependencies are Offline or Their Declared hash Differs from Actual hash
Date: Sat, 21 Nov 2015 16:02:37 +0000
Message-ID: <11177.c158658824@nixpkgs.nixlore.dev>
In-Reply-To: <11177@nixpkgs.nixlore.dev>
References: <11177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11177#issuecomment-158658824
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martinvahi: `fetchurl` supports using a list in `urls` instead of `url`.
