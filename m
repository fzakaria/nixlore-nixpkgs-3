From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git has an undeclared runtime dependency on ssh
Date: Fri, 18 Feb 2022 20:10:15 +0000
Message-ID: <1923.c1045118292@nixpkgs.nixlore.dev>
In-Reply-To: <1923@nixpkgs.nixlore.dev>
References: <1923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1923#issuecomment-1045118292
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution to this issue is now causing a different issue on Fedora: https://github.com/NixOS/nixpkgs/issues/160527 (https://github.com/NixOS/nixpkgs/issues/160527#issuecomment-1045114855)
I'm not sure if we should really hard-code a SSH binary or if we should e.g. just reference a SSH binary as a fallback.
Opinions welcome :)
