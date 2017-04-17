From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to patch a program which relies on /proc/[pid]/exe?
Date: Mon, 17 Apr 2017 08:13:14 +0000
Message-ID: <24955.c294429393@nixpkgs.nixlore.dev>
In-Reply-To: <24955@nixpkgs.nixlore.dev>
References: <24955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24955#issuecomment-294429393
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `argv[0]` contains the full path so you could use that?
