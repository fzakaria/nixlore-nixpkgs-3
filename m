From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typora: 0.9.31 -> 0.9.38
Date: Sun, 05 Nov 2017 17:33:03 +0000
Message-ID: <31270.c341990356@nixpkgs.nixlore.dev>
In-Reply-To: <31270@nixpkgs.nixlore.dev>
References: <31270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31270#issuecomment-341990356
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you also prevent the duplication of files caused by `cp -av $out/usr/* $out`?
