From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubelet service doesn't start on a system with swap
Date: Thu, 22 Nov 2018 07:58:49 +0000
Message-ID: <50443.c440943748@nixpkgs.nixlore.dev>
In-Reply-To: <50443@nixpkgs.nixlore.dev>
References: <50443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50443#issuecomment-440943748
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, the point of the upstream setting is presumably to protect against users accidentally runny kubelets on swap-enabled machines by accident. Inverting the default would void this safety. Let's not do that unless we have very good reason. :)
