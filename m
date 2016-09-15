From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable JNI for secp256k1
Date: Thu, 15 Sep 2016 21:24:25 +0000
Message-ID: <18638.c247459673@nixpkgs.nixlore.dev>
In-Reply-To: <18638@nixpkgs.nixlore.dev>
References: <18638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18638#issuecomment-247459673
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please, add a parameter (disabled by default). This way interested users can enable it with `secp256k1.override { enableJni = true; }`.
