From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: improvements
Date: Tue, 12 Jun 2018 12:39:15 +0000
Message-ID: <41884.r127937899@nixpkgs.nixlore.dev>
In-Reply-To: <41884@nixpkgs.nixlore.dev>
References: <41884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41884#pullrequestreview-127937899
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One remark about the bindAddress/advertiseAddress combination as a comment.

In theory having a configurable CNI directory might come in handy for testing; although because I can't think of a use-case right now where this is better than changing the verbatim config in the expressions. Could you name one such example?
While we are discussing CNI, how do we handle [`--cni-bin-dir`](https://kubernetes.io/docs/concepts/extend-kubernetes/compute-storage-net/network-plugins)?
