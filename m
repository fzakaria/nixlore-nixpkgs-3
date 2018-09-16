From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix for pytorch-0.4.1 cuda-enabled build.
Date: Sun, 16 Sep 2018 08:50:48 +0000
Message-ID: <46562.c421726049@nixpkgs.nixlore.dev>
In-Reply-To: <46562@nixpkgs.nixlore.dev>
References: <46562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46562#issuecomment-421726049
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji. Both @jyp and me experienced problems building it ourselves. Installation process stops saying there is reference to build directory in RPATH section of one of libraries built. I suspect hydra only test cpu-only build, but most people need gpu-enabled one.
