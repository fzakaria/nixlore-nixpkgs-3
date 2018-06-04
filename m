From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Point nix at curl 7.59.0
Date: Mon, 04 Jun 2018 23:31:59 +0000
Message-ID: <41452.c394532684@nixpkgs.nixlore.dev>
In-Reply-To: <41452@nixpkgs.nixlore.dev>
References: <41452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41452#issuecomment-394532684
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej that was my finding as well when bisecting! (https://github.com/dtzWill/nix/commit/ba509d834086401d3e7a60c2ba3955a1c6e606d8)

Sorry for not better communicating findings earlier, but wasn't sure problem wasn't in my setup/environment  Thanks for investigating and getting a workaround in place!
