From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build cargo-vendor from source
Date: Mon, 04 Dec 2017 19:24:24 +0000
Message-ID: <32254.c349076545@nixpkgs.nixlore.dev>
In-Reply-To: <32254@nixpkgs.nixlore.dev>
References: <32254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32254#issuecomment-349076545
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any ideas on how to get started with this? We probably have to (semi) manually keep track of the dependencies (of one version)?

Once the first version exists we could probably refer to that as some kind of bootstrap stage to build newer versions of `cargo-vendor` using itself?
