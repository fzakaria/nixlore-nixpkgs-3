From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scanimage segfault
Date: Thu, 09 Apr 2020 12:30:22 +0000
Message-ID: <84806.c611501584@nixpkgs.nixlore.dev>
In-Reply-To: <84806@nixpkgs.nixlore.dev>
References: <84806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84806#issuecomment-611501584
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha! It seems this may have something to do with my printing setup because when I turn off
```
services.printing.enable = true;
```
then suddenly this segfault doesn't happen anymore.
In any case, it's not a nixpkgs problem.
