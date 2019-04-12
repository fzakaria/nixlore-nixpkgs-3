From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.{tensorflow-probability,dm-sonnet,graph_nets}: init
Date: Fri, 12 Apr 2019 18:01:31 +0000
Message-ID: <59363.c482668011@nixpkgs.nixlore.dev>
In-Reply-To: <59363@nixpkgs.nixlore.dev>
References: <59363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59363#issuecomment-482668011
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofBorg failure:
> The TensorFlow library was compiled to use AVX instructions, but these aren't available on your machine.

Seems to be an issue with the binary build of tensorflow and an older ofBorg builder. Not related to this.
