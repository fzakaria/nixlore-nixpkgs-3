From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rubyPackages: remove global v8 pinning
Date: Sun, 03 Nov 2019 12:18:54 +0000
Message-ID: <72419.c549131051@nixpkgs.nixlore.dev>
In-Reply-To: <72419@nixpkgs.nixlore.dev>
References: <72419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72419#issuecomment-549131051
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember that `execjs` was used to select the JS evaluator engine and you could switch from `therubyracer` to just invoking `nodejs`, which is what most people do nowadays probably.
