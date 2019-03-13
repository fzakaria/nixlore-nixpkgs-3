From: "Kaali" <Kaali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Darwin support for ccls
Date: Wed, 13 Mar 2019 10:12:12 +0000
Message-ID: <56673.c472360053@nixpkgs.nixlore.dev>
In-Reply-To: <56673@nixpkgs.nixlore.dev>
References: <56673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56673#issuecomment-472360053
X-GitHub-Login: Kaali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like PR https://github.com/NixOS/nixpkgs/pull/56645 changed something with llvmPackages. On macOS llvmPackages_latest doesn't provide the latest LLVM anymore. Version 5 is used instead, and ccls requires a newer version.

I could either set it to some specific version, or does somebody know why _latest returns version 5 here?
