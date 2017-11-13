From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minikube 0.23 cannot download localkube
Date: Mon, 13 Nov 2017 19:59:52 +0000
Message-ID: <31602.c344039609@nixpkgs.nixlore.dev>
In-Reply-To: <31602@nixpkgs.nixlore.dev>
References: <31602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31602#issuecomment-344039609
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kubernetes/minikube#2089 broke this for us, I sent a PR to use the bundled `localkube` again
