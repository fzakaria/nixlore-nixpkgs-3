From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add options for kexAlgorithms, ciphers and MACs
Date: Sun, 26 Aug 2018 19:43:53 +0000
Message-ID: <39232.c416064981@nixpkgs.nixlore.dev>
In-Reply-To: <39232@nixpkgs.nixlore.dev>
References: <39232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39232#issuecomment-416064981
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this please be back ported to stable? Currently there is no way to specify ciphers there and the defaults lead to breakage with syncorg git integration on android.
