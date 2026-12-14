From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/openssh: default to post-quantum key exchange and ECDSA host keys
Date: Mon, 14 Dec 2026 12:45:10 +0000
Message-ID: <602306.rc4913158344@nixpkgs.nixlore.dev>
In-Reply-To: <602306.patch.e544ae4d1c47@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev> <602306.patch.e544ae4d1c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306#discussion_r4913158344
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214124510.hSvp2nwmi_bmJxxGMXbooe_mUkLMSqdt9jRARWAPQYU@z>

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix

FWIW when the next OpenSSH version is released, I'd switch this to `ssh-mldsa87-p384`, [added recently to master](https://github.com/openssh/openssh-portable/commit/fc6f265302adcbf88c5b4273e9cc9f4e5f81ab94).
