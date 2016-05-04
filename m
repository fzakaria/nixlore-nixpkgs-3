From: "yacinehmito" <yacinehmito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciidoctor: Init at 1.5.4
Date: Wed, 04 May 2016 11:25:35 +0000
Message-ID: <15135.c216832968@nixpkgs.nixlore.dev>
In-Reply-To: <15135@nixpkgs.nixlore.dev>
References: <15135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15135#issuecomment-216832968
X-GitHub-Login: yacinehmito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to add a whitelist attribute to bundlerEnv but finally decided to go the ugly route and delete manually the unneeded executables. It's much simpler and doesn't require to list the extensions.
