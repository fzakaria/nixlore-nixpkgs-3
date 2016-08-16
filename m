From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: Fix failing build
Date: Tue, 16 Aug 2016 18:13:50 +0000
Message-ID: <17764.c240189269@nixpkgs.nixlore.dev>
In-Reply-To: <17764@nixpkgs.nixlore.dev>
References: <17764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17764#issuecomment-240189269
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin: I'm sorry, I was overly hasty when removing the patch that finds LAPACK. It is still necessary. :-/ The other change `hdf5 -> hdf5-cpp` is however adequate: https://github.com/NixOS/nixpkgs/pull/17781
