From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add package tpm2-tools (+ deps) to nixpkgs
Date: Tue, 19 Feb 2019 19:04:08 +0000
Message-ID: <55749.c465267114@nixpkgs.nixlore.dev>
In-Reply-To: <55749@nixpkgs.nixlore.dev>
References: <55749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55749#issuecomment-465267114
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marked ibm-sw-tpm2 as platforms.linux -- doesn't seem like upstream builds on MacOS properly (and I doubt it will be useful to anyone anyway, other than for running tpm2-tss tests).

The aarch64 failures seemed unrelated to this change though, seems like there's a dependency broken.
