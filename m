From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numpy fails to build on newer CPUs (due to current openblas 0.2.14 dependency)
Date: Sun, 13 Mar 2016 14:07:33 +0000
Message-ID: <13163.c195961903@nixpkgs.nixlore.dev>
In-Reply-To: <13163@nixpkgs.nixlore.dev>
References: <13163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13163#issuecomment-195961903
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evaluation with openblas 0.2.15: https://headcounter.org/hydra/eval/312337
Evaluation with openblas 0.2.16.rc1: https://headcounter.org/hydra/eval/312284

We get a segfault with scikitlearn when using 0.2.15, but not anymore with 0.2.16.rc1.
@bjornfor , could you try building the current PR?
