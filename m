From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudatoolkit: add 10.1.243
Date: Tue, 05 Nov 2019 23:47:17 +0000
Message-ID: <68954.c550075477@nixpkgs.nixlore.dev>
In-Reply-To: <68954@nixpkgs.nixlore.dev>
References: <68954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68954#issuecomment-550075477
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @knedlsepp Looks good. All those now optional build steps are no longer required because they cleaned up their build system?

Yes, cudatoolkit 10.1 is actually rather straightforward to package. (I can proof that: I did package it independently from this PR starting from a clean slate:  https://github.com/knedlsepp/nixpkgs/commit/630068ecdbe3f53901cee19ddf6a05675ce89766 )
