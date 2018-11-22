From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubelet service doesn't start on a system with swap
Date: Thu, 22 Nov 2018 07:57:04 +0000
Message-ID: <50443.c440943334@nixpkgs.nixlore.dev>
In-Reply-To: <50443@nixpkgs.nixlore.dev>
References: <50443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50443#issuecomment-440943334
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a string yes. Sorry.

However I don't agree that we should change the default behavior of components, unless there's a strong reason for doing so. If the Kubernetes maintainers recommend against running the kubelet on swap-enabled nodes, it's not up to us to nullify this.
