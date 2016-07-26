From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam, aspcud: init packages for external solver
Date: Tue, 26 Jul 2016 09:25:50 +0000
Message-ID: <16938.c235213000@nixpkgs.nixlore.dev>
In-Reply-To: <16938@nixpkgs.nixlore.dev>
References: <16938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16938#issuecomment-235213000
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the suggested changes, LGTM.  

I can definitely confirm that `opam`'s internal solver will crap out on trivial updates, so I agree with @hakuch that depending on `aspcud` is a good default.
