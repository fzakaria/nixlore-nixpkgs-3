From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x42-plugins: 20180812 -> 20181103
Date: Wed, 28 Nov 2018 18:36:57 +0000
Message-ID: <51130.c442556800@nixpkgs.nixlore.dev>
In-Reply-To: <51130@nixpkgs.nixlore.dev>
References: <51130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51130#issuecomment-442556800
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-msse` is an x86 specific flag and Hydra confirms it never builds successfully on ARMv8.
@magnetophon can you restrict platforms to x86 or mark as broken on aarch64 ?
