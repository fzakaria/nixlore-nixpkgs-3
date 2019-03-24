From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.hfsevents fails to build on darwin
Date: Sun, 24 Mar 2019 11:11:21 +0000
Message-ID: <58028.c475948811@nixpkgs.nixlore.dev>
In-Reply-To: <58028@nixpkgs.nixlore.dev>
References: <58028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58028#issuecomment-475948811
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Is a full regen expected on 19.03 as well before release? Right now, the `darwin-tested` job does not eval because of this, but I guess we don't need to manually poke it if it's going to be regenerated. :)
