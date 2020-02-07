From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gettext: refactor and split in multiple packages
Date: Fri, 07 Feb 2020 11:17:58 +0000
Message-ID: <79171.c583347909@nixpkgs.nixlore.dev>
In-Reply-To: <79171@nixpkgs.nixlore.dev>
References: <79171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79171#issuecomment-583347909
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, some packages build do require (explicitly) `msgfmt`.

Do we have a simple way to have a “old style” `gettext` dependency translate into `gettext-runtime` as a buildInput and `gettext-tools` as a nativeBuildInput ?

I am not sure of a nice way to approach that :thinking: suggestions ?
