From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] Janestreet
Date: Fri, 16 Sep 2016 17:21:43 +0000
Message-ID: <18572.c247657733@nixpkgs.nixlore.dev>
In-Reply-To: <18572@nixpkgs.nixlore.dev>
References: <18572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18572#issuecomment-247657733
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have easy access to a darwin machine, but `ppx_core` as a piece of software does work on OSX outside of this packagaing.

@joachifm It's not a regression since `ppx_core` is not in nixpkgs yet, but should probably be fixed before merging since I know the packages I'm adding/updating work on OSX when installed via OPAM.
