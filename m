From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minikube 0.22.1 (and greater?) doesn't build on Darwin due to hyperkit
Date: Wed, 15 Nov 2017 16:27:36 +0000
Message-ID: <30133.c344647617@nixpkgs.nixlore.dev>
In-Reply-To: <30133@nixpkgs.nixlore.dev>
References: <30133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30133#issuecomment-344647617
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You shouldn't need that driver anymore in the latest minikube, since they pulled xhyve support into the main codebase
