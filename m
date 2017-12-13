From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] KDE Frameworks 5.41
Date: Wed, 13 Dec 2017 14:06:54 +0000
Message-ID: <32608.c351400831@nixpkgs.nixlore.dev>
In-Reply-To: <32608@nixpkgs.nixlore.dev>
References: <32608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32608#issuecomment-351400831
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

The updated taglib broke a few packages (https://hydra.nixos.org/eval/1418062#tabs-now-fail) by switching to the static build by default ([NEWS](https://github.com/taglib/taglib/blob/v1.11.1/NEWS#L35)), 04fcbefd81d6459675c84ce857e36dcb5f464057 fixes them.
