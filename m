From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nocrypto: 0.5.1 -> 0.5.3
Date: Fri, 18 Nov 2016 13:10:56 +0000
Message-ID: <20505.c261528219@nixpkgs.nixlore.dev>
In-Reply-To: <20505@nixpkgs.nixlore.dev>
References: <20505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20505#issuecomment-261528219
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl this is fine though, because the only package which depends on `nocrypto` currently is `x509` which also only evaluates for ocaml-version 4.02 or higher.
