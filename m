From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: racket broken since 6.10 introduced back in August
Date: Mon, 05 Feb 2018 01:42:16 +0000
Message-ID: <34576.c362960024@nixpkgs.nixlore.dev>
In-Reply-To: <34576@nixpkgs.nixlore.dev>
References: <34576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34576#issuecomment-362960024
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that if gcc is really necessary, it simply doesn't work. Not gcc 7, not gcc 6, and gcc 5 doesn't even compile (doesn't apply patches cleanly  #33722 ). I'm trying to find out when that (gcc 6 and 7) happened too, but in the meantime I will see if I can get racket built with clang.
