From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable channels have not been updated in over 10 days
Date: Wed, 26 Dec 2018 17:21:10 +0000
Message-ID: <52929.c449996718@nixpkgs.nixlore.dev>
In-Reply-To: <52929@nixpkgs.nixlore.dev>
References: <52929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52929#issuecomment-449996718
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python37 seems to have been broken by a patch introduced in https://github.com/NixOS/nixpkgs/pull/42925 not applying after https://github.com/NixOS/nixpkgs/commit/552d8a70d4c47a6e52a8e0b26e3a2e33d5b94ca6 on Darwin. cc @veprbl
