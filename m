From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Build Tensorflow and libtensorflow from source
Date: Sat, 24 Aug 2019 10:48:30 +0000
Message-ID: <64716.c524540813@nixpkgs.nixlore.dev>
In-Reply-To: <64716@nixpkgs.nixlore.dev>
References: <64716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64716#issuecomment-524540813
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar in case you haven't noticed yet, the tensorflow build (py2 and py3, but there are different issues for py2 and py3 I think) is [currently](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python37Packages.tensorflow.x86_64-linux) failing. Unfortunately I don't have access to the necessary compute resources to debug this right now.
