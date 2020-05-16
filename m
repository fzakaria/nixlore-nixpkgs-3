From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/podman: libpod.conf -> containers.conf
Date: Sat, 16 May 2020 09:31:04 +0000
Message-ID: <87792.c629616894@nixpkgs.nixlore.dev>
In-Reply-To: <87792@nixpkgs.nixlore.dev>
References: <87792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87792#issuecomment-629616894
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @saschagrunert Are there any plans for CRI-O to use this file as well?

Not in the near term future. The idea was to migrate CRI-O on top of podman, which would give us automatically the containers.conf possibility. I can check if we can build a middle layer in the meanwhile.
