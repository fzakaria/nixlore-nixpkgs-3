From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rabbit MQ management UI is not accessing when running with nixos 17.09 + docker 17.09
Date: Mon, 06 Nov 2017 19:03:56 +0000
Message-ID: <30289.c342251316@nixpkgs.nixlore.dev>
In-Reply-To: <30289@nixpkgs.nixlore.dev>
References: <30289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30289#issuecomment-342251316
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus the test is working in manual mode for me, when I pull official `rabbitmq:3.6.12-management` image. It works indeed. Though I could not run the full  automated test, it hangs after starting the `rabbit` service. I then changed `--detach=false` to `--detach` to make sure it proceeds. But that still hangs. Am I doing something wrong here? ([here](https://github.com/kuznero/nixpkgs/blob/7761489d2e561dca66039038a4a64419df611dcc/nixos/tests/docker-swarm.nix) is the test)
