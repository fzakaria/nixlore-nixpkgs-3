From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: fix control-plane-online prestart dependency
Date: Mon, 29 Apr 2019 14:37:02 +0000
Message-ID: <60415.c487605386@nixpkgs.nixlore.dev>
In-Reply-To: <60415@nixpkgs.nixlore.dev>
References: <60415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60415#issuecomment-487605386
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes #60358, right?

> The kubeconfig provided to the kubernetes-control-plane-online.service is invalid.

Um, is this okay though?
