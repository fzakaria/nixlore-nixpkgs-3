From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Fri, 13 Mar 2020 13:47:02 +0000
Message-ID: <72029.c598728146@nixpkgs.nixlore.dev>
In-Reply-To: <72029@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#issuecomment-598728146
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I saw some interest for this PR on IRC by @danderson, so here I am with a ping :)

Glad to know there's interest. It'll be a big step if NixOS will support TPM2 modules without much hassle and manual setup. There's great potential, as long as the TPM is not an [Intel fTPM](https://blog.ptsecurity.com/2020/03/intelx86-root-of-trust-loss-of-trust.html).

I've tried to address all your change requests and they did improve the module quite a lot. Maybe this will be the last iteration? :) Feel free to "resolve" the conversations if you feel I've sufficiently addressed the underlying issues.

When this is merged I can finally write my blog post on how to do TPM-based SSH using the PKCS#11 module.
