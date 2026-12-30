From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchexec: 2.5.1 -> 2.10.0
Date: Wed, 30 Dec 2026 11:22:19 +0000
Message-ID: <594731.c8219240996@nixpkgs.nixlore.dev>
In-Reply-To: <594731@nixpkgs.nixlore.dev>
References: <594731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594731#issuecomment-8219240996
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Summary of this latest change:
 
* disable the three tests on darwin (I gated it with `stdenv.hostPlatform.isDarwin` - should it be `buildPlatform` instead? does it make a difference?)
* add completions for nushell and powershell
* add `versionCheckHook`

@smancill could you please check the PR again on macos?
