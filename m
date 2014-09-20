From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AfterStep (version 2.2.12): New Package
Date: Sat, 20 Sep 2014 23:03:41 +0000
Message-ID: <4177.c56283082@nixpkgs.nixlore.dev>
In-Reply-To: <4177@nixpkgs.nixlore.dev>
References: <4177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4177#issuecomment-56283082
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You had the wrong license and you were missing a `with stdenv.lib` before meta so it did not even evaluate but it compiles fine after I fixed that.
