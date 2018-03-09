From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kube-proxy is broken by iptables 1.6.1 -> 1.6.2
Date: Fri, 09 Mar 2018 06:44:00 +0000
Message-ID: <35544.c371727917@nixpkgs.nixlore.dev>
In-Reply-To: <35544@nixpkgs.nixlore.dev>
References: <35544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35544#issuecomment-371727917
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More tracking links:

https://github.com/kubernetes/kubernetes/pull/60133

I might go ahead and patch this or include an older iptables-restore with kube-proxy if this doesn't get resolved upstream in time for 18.03
