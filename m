From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] t3code: 0.1.8 -> 0.1.17
Date: Wed, 02 Dec 2026 00:41:26 +0000
Message-ID: <589125.rc4763129397@nixpkgs.nixlore.dev>
In-Reply-To: <589125.rc4762499202@nixpkgs.nixlore.dev>
References: <589125@nixpkgs.nixlore.dev> <589125.rc4762499202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589125#discussion_r4763129397
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202004126.voiEpIoF7fVlBQ7gqFPYlwrMQsCso2NGyoLscc8NFuo@z>

> diff --git a/pkgs/by-name/t3/t3code/capture-helper.nix b/pkgs/by-name/t3/t3code/capture-helper.nix

Why the split? The shared recipe is pretty small
both helpers ship by default, and `t3code` picks the one it needs at runtime.
