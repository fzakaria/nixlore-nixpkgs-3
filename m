From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: minor module fixes
Date: Wed, 06 Mar 2019 18:08:00 +0000
Message-ID: <56589.c470213638@nixpkgs.nixlore.dev>
In-Reply-To: <56589@nixpkgs.nixlore.dev>
References: <56589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56589#issuecomment-470213638
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

He, the changes apply and it does not even rebuild the tests :) but i think they are sane nevertheless.
Confirming the flag has to be `--tls-private-key-file` from https://kubernetes.io/docs/reference/command-line-tools-reference/kube-controller-manager/
:+1:
