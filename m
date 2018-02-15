From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap and sandbox shells miss getopts
Date: Thu, 15 Feb 2018 18:56:17 +0000
Message-ID: <35014.c366026245@nixpkgs.nixlore.dev>
In-Reply-To: <35014@nixpkgs.nixlore.dev>
References: <35014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35014#issuecomment-366026245
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further investigation it seems I was mistaken after all and `patchShebangs` fixes the problem. I'll submit a PR later. Not sure why didn't it work before -- perhaps I was mistaken in `patchShebangs` syntax and didn't notice it?...
