From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocl-icd does not build on macOS
Date: Thu, 26 Apr 2018 19:35:50 +0000
Message-ID: <33073.c384764231@nixpkgs.nixlore.dev>
In-Reply-To: <33073@nixpkgs.nixlore.dev>
References: <33073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33073#issuecomment-384764231
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While ocl-icd does not build, the real issue was with theano. `ocl-icd` is not necessary on darwin, so I would suggest closing this.
