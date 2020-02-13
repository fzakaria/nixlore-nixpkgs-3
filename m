From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra: nixos/release-20.03 and unstable fails to evaluate
Date: Thu, 13 Feb 2020 07:23:43 +0000
Message-ID: <79907.c585588236@nixpkgs.nixlore.dev>
In-Reply-To: <79907@nixpkgs.nixlore.dev>
References: <79907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79907#issuecomment-585588236
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The evaluator dies with `hydra-eval-jobs returned signal 9` but also random builds fail with 9. Would the evaluator kill remote jobs when it runs out of memory? Or could those be builds that happen to run on the evaluator?
