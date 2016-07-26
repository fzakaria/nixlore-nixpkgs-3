From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: support on Darwin
Date: Tue, 26 Jul 2016 18:35:35 +0000
Message-ID: <8849.c235363151@nixpkgs.nixlore.dev>
In-Reply-To: <8849@nixpkgs.nixlore.dev>
References: <8849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8849#issuecomment-235363151
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch: default wine is forced to `i686-linux`; your passing won't override that. Cross-compilation isn't that easy with nixpkgs.
