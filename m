From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] netbsd.compat: fix build with musl
Date: Wed, 06 Jun 2018 14:19:39 +0000
Message-ID: <41537.c395085624@nixpkgs.nixlore.dev>
In-Reply-To: <41537@nixpkgs.nixlore.dev>
References: <41537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41537#issuecomment-395085624
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On staging I'm getting this: https://gist.github.com/dtzWill/f3a12fc18d2c16a9616f1ceb448003bc

Which looks like we need to specify/provide a host-native compiler...  `depsBuildBuild = [ buildPackages.stdenv.cc ]` ?
