From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.6 tensorflowWithCuda cannot be imported due to being unable to find libcublas.so.8.0
Date: Fri, 02 Mar 2018 00:14:26 +0000
Message-ID: <31027.c369776528@nixpkgs.nixlore.dev>
In-Reply-To: <31027@nixpkgs.nixlore.dev>
References: <31027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31027#issuecomment-369776528
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `cudnn_cudatoolkit9 = lib.overrideDerivation cudnn_cudatoolkit9 (self: { src =./path/to/cudnn; })`
