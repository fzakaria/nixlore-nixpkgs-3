From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libvirt: prevent OVMF path from being garbage collected
Date: Fri, 14 Jul 2017 20:07:47 +0000
Message-ID: <27387.c315455168@nixpkgs.nixlore.dev>
In-Reply-To: <27387@nixpkgs.nixlore.dev>
References: <27387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27387#issuecomment-315455168
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, a VM created with UEFI firmware will fail to start once the OVMF path is garbage collected (tested today). So I'm merging.
