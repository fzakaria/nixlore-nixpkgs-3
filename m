From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnss-sdr: init at 0.0.9 (and patch armadillo's buildInputs)
Date: Wed, 19 Jul 2017 20:46:13 +0000
Message-ID: <27505.c316511906@nixpkgs.nixlore.dev>
In-Reply-To: <27505@nixpkgs.nixlore.dev>
References: <27505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27505#issuecomment-316511906
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Afaik openblas should include all lapack routines, so I think we should check why armadillo depends on an extra library for that.
