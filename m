From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libsForQt5.qgpgme fails tests (breaking kde/plasma)
Date: Wed, 09 Jan 2019 06:01:00 +0000
Message-ID: <53632.c452581982@nixpkgs.nixlore.dev>
In-Reply-To: <53632@nixpkgs.nixlore.dev>
References: <53632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53632#issuecomment-452581982
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cause is most likely qt 5.11 to 5.12 upgrade, as the aarch64 build started failing the test then: https://hydra.nixos.org/build/86769014
