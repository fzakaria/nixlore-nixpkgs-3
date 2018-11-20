From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twemoji-color-font: 1.4 -> 11.2.0
Date: Tue, 20 Nov 2018 09:00:48 +0000
Message-ID: <50775.c440194951@nixpkgs.nixlore.dev>
In-Reply-To: <50775@nixpkgs.nixlore.dev>
References: <50775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50775#issuecomment-440194951
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I looked at Hydra logs afterwards and it built fine previously:
18.03: https://hydra.nixos.org/job/nixos/release-18.03-aarch64/nixpkgs.twemoji-color-font.aarch64-linux
18.09: https://hydra.nixos.org/job/nixos/release-18.09-aarch64/nixpkgs.twemoji-color-font.aarch64-linux

(latest failures for 18.09 are unrelated).
So I'd say we merge. Hydra ARM builder will be the one with more resources.
