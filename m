From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: propagatedUserEnvPackages vs. propagatedUserEnvPkgs
Date: Wed, 15 Apr 2015 11:45:55 +0000
Message-ID: <776.c93346140@nixpkgs.nixlore.dev>
In-Reply-To: <776@nixpkgs.nixlore.dev>
References: <776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/776#issuecomment-93346140
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin `passthru` from what I've learned is supposed to be a set of attributes that will get added to the derivation's set so that other (usually depending) packages can refer to it if needed. Example uses might be using it to expose a particular build setting a derivation was built with so that a depending package can maybe either compile itself differently or make an assertion if it knows it won't work with a dependent package built in a certain way.
