From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS Manual: Make it easier to debug
Date: Wed, 28 Jun 2017 21:48:27 +0000
Message-ID: <26940.c311801956@nixpkgs.nixlore.dev>
In-Reply-To: <26940@nixpkgs.nixlore.dev>
References: <26940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26940#issuecomment-311801956
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I think I broke GitHub, because now I cannot see my comments anymore either via the add single line comment feature, which always has worked before or alternatively someone banned me from reviews? Anyway, the comment was about not using `echo -n` and instead using `printf %s`, because of non-portability of `echo -n`.
