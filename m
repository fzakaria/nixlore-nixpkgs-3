From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python script packaged with (python3.withPackages ...) as build input not working on Darwin (shebang issue?)
Date: Sun, 28 Jul 2019 11:06:49 +0000
Message-ID: <65351.c515753370@nixpkgs.nixlore.dev>
In-Reply-To: <65351@nixpkgs.nixlore.dev>
References: <65351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65351#issuecomment-515753370
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I recall the issue. On Darwin it is not possible to use a wrapper as a shebang.
