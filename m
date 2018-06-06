From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libstdc++5 broken on master
Date: Wed, 06 Jun 2018 20:40:20 +0000
Message-ID: <41585.c395206367@nixpkgs.nixlore.dev>
In-Reply-To: <41585@nixpkgs.nixlore.dev>
References: <41585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41585#issuecomment-395206367
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the [log](https://hydra.nixos.org/build/75465328/nixlog/1) it doesn't appear that there is anything wrong with the derivation, and `libstdcxx5` builds locally here. This issue will probably resolve itself with the next rebuild.
