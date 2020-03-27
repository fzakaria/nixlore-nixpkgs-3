From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python.pkgs.{tensorflow,tensorflow-estimator,tensorflow-tensorboard}-2: Init at 2.0.0
Date: Fri, 27 Mar 2020 20:58:38 +0000
Message-ID: <83518.c605312224@nixpkgs.nixlore.dev>
In-Reply-To: <83518@nixpkgs.nixlore.dev>
References: <83518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83518#issuecomment-605312224
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah so the defaults between 1 and 2 are *already* inconsistent between `tensorflow` and `tensorflow-evaluator`. I think that means the automatic-default version thing to do will be hard. I rather do it later with a round of breaking changes, if that is alright. It is also complicated by some `tensorflow-*` using tensorflow, and others being used *by* tensorflow.

 I did fix the unneeded 3rd version, however.
