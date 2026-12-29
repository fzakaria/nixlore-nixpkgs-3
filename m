From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: Add macOS VMs
Date: Tue, 29 Dec 2026 04:00:47 +0000
Message-ID: <429189.c8173667116@nixpkgs.nixlore.dev>
In-Reply-To: <429189@nixpkgs.nixlore.dev>
References: <429189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429189#issuecomment-8173667116
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My assumption that this work, aside from the open review comments, is blocked by QEMU not supporting macOS v13+? Or are non-QEMU options yet to be explored (e.g. Tart, as mentioned above, or [vfkit](https://github.com/crc-org/vfkit)).

Please correct me if that's not the case. Just curious on the state of things here.
