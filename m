From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pigz: 2.3.4 -> 2.4
Date: Sat, 10 Mar 2018 21:49:42 +0000
Message-ID: <36668.c372069890@nixpkgs.nixlore.dev>
In-Reply-To: <36668@nixpkgs.nixlore.dev>
References: <36668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36668#issuecomment-372069890
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `makeFlags = [ "CC=cc" ];` is needed to fix the Darwin build.
