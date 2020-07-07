From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cataclysmDDA: add modding interface
Date: Tue, 07 Jul 2020 16:37:56 +0000
Message-ID: <84873.c654983704@nixpkgs.nixlore.dev>
In-Reply-To: <84873@nixpkgs.nixlore.dev>
References: <84873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84873#issuecomment-654983704
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's one glaring issue with this PR, and it's the documentation. It's not a part of any user facing material like the nixpkgs manual. I believe that section would belong there because it's "how to configure a package". We luckily can include markdown into the nixpkgs manual, if it was the nixos one you'd have to translate it to docbook. I don't think our documentation on how to do this is sufficient however https://nixos.org/nixpkgs/manual/#chap-contributing (and I'm not sure how either). Perhaps asking how in #nixos-dev will help.
