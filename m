From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add: XAPI (or Xenserver or XCP) + dependencies
Date: Mon, 06 Jul 2015 23:21:43 +0000
Message-ID: <5529.c119025722@nixpkgs.nixlore.dev>
In-Reply-To: <5529@nixpkgs.nixlore.dev>
References: <5529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5529#issuecomment-119025722
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the very long delay. I don't want the PR to be lost, so here is another attempt to bring it upstream ;)

 I've split the PR:
- updates of existing ocaml modules: #8669 #8670 #8671
- new ocaml modules: #8672
- xenserver buildroot related: #8673 
- all other XAPI packages are in this PR

Please let me know if you encounter any evaluation or build errors, or if there are other changes that are required before merging the PR upstream.

Many thanks in advance!
