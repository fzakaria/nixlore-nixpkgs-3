From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glog: 0.3.4 -> 0.3.5
Date: Sun, 12 Nov 2017 21:04:05 +0000
Message-ID: <31559.c343767533@nixpkgs.nixlore.dev>
In-Reply-To: <31559@nixpkgs.nixlore.dev>
References: <31559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31559#issuecomment-343767533
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis' Darwin job is failing in building `kinetic-cpp-client` but this was [already failing](https://hydra.nixos.org/job/nixpkgs/nixpkgs-17.09-darwin/kinetic-cpp-client.x86_64-darwin) before.

Currently running a nox-review pr on nixos-17.09
