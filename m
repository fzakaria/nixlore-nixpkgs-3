From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Sun, 16 Sep 2018 21:13:19 +0000
Message-ID: <45670.c421834634@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-421834634
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I normally don't use flannel for my clusters, so I guess I totally overlooked that. In the future, I would like to replace flannel another CNI implemention like Calico or Kube-router that either doesn't use etcd at all, or use kubernetes crd's (apiserver as proxy) for storing state in etcd. ... But for now, I guess I'd have to try and generate a separate CA-cert for etcd.

AFAIK flannel has gained the possibility to talk to the k8s API. PTAL at https://github.com/coreos/flannel/blob/master/Documentation/kubernetes.md#kube-flannelyaml
