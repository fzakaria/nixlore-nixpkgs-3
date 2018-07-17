From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: Fix CVE-2015-8863 and CVE-2016-4074
Date: Tue, 17 Jul 2018 02:54:31 +0000
Message-ID: <18908.c405443407@nixpkgs.nixlore.dev>
In-Reply-To: <18908@nixpkgs.nixlore.dev>
References: <18908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18908#issuecomment-405443407
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fatbearinc jq 1.5 is not safe, but this PR pulls in two patches for jq 1.5 for the CVEs, so the jq package in Nixpkgs is patched against both CVEs.
