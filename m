From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.{ssreflect,mathcomp}: 1.6.1 -> 1.6.4
Date: Tue, 07 Nov 2017 17:10:54 +0000
Message-ID: <31354.c342553197@nixpkgs.nixlore.dev>
In-Reply-To: <31354@nixpkgs.nixlore.dev>
References: <31354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31354#issuecomment-342553197
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mathcomp 1.6.4 is not compatible with Coq 8.4. Therefore, this patch broke `coqPackages_8_4.mathcomp` and related.
