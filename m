From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: fix control-plane-online prestart dependency
Date: Tue, 30 Apr 2019 11:46:33 +0000
Message-ID: <60415.c487920947@nixpkgs.nixlore.dev>
In-Reply-To: <60415@nixpkgs.nixlore.dev>
References: <60415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60415#issuecomment-487920947
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azazel75 AFAIK there's no point in backporting this, since the `kube-control-plane-online`-unit is not part of the 19.03 kubernetes module?
