From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang: add lib output
Date: Tue, 16 Jan 2018 07:58:35 +0000
Message-ID: <33342.c357880729@nixpkgs.nixlore.dev>
In-Reply-To: <33342@nixpkgs.nixlore.dev>
References: <33342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33342#issuecomment-357880729
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this broke some reverse dependencies, e.g. [lldb](https://hydra.nixos.org/build/67577542) (multiple versions) or [firefox](https://hydra.nixos.org/build/67559493).
