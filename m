From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.03
Date: Fri, 28 Feb 2020 18:51:09 +0000
Message-ID: <80379.c592672404@nixpkgs.nixlore.dev>
In-Reply-To: <80379@nixpkgs.nixlore.dev>
References: <80379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80379#issuecomment-592672404
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek and I kicked off a bunch of builds on 20.03 compiled against CUDA and MKL. Generally looks good! Pytorch builds for example.

Tensorflow does not, which is known. Airflow fails as well: https://hydra.nix-data.org/eval/172#tabs-still-fail
