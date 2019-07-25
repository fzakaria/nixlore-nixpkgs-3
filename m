From: "flowerornament" <flowerornament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urbit: 0.7.4 -> 0.8.0
Date: Thu, 25 Jul 2019 17:34:35 +0000
Message-ID: <65301.c515139350@nixpkgs.nixlore.dev>
In-Reply-To: <65301@nixpkgs.nixlore.dev>
References: <65301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65301#issuecomment-515139350
X-GitHub-Login: flowerornament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtobin the error seems to reference 'not listing outputs', and I noticed there are no outputs declared at all. The workings of this thing are a lot more complicated than I have time to figure out, but it would appear [each of these](https://github.com/urbit/urbit/tree/master/pkg) might be construed as an output?

https://nixos.org/nixpkgs/manual/#chap-multiple-output
