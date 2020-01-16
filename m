From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.tensorflow: 1.15.0 -> 2.0.0
Date: Thu, 16 Jan 2020 09:41:08 +0000
Message-ID: <70910.c575067372@nixpkgs.nixlore.dev>
In-Reply-To: <70910@nixpkgs.nixlore.dev>
References: <70910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70910#issuecomment-575067372
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is anyone aware of packages in nixpkgs that actually still have a hard dependency on tf1?
> 
> As far as I know the Haskell tensorflow package, because it requires `libtensorflow`. @basvandijk

`Note: There is no libtensorflow support for TensorFlow 2 yet. It is expected in a future release.`  https://www.tensorflow.org/install/lang_c
