From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.arviz: init at 0.5.1
Date: Tue, 26 Nov 2019 04:52:21 +0000
Message-ID: <73988.c558459116@nixpkgs.nixlore.dev>
In-Reply-To: <73988@nixpkgs.nixlore.dev>
References: <73988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73988#issuecomment-558459116
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-review` happy on macos 10.13

@risicle I'm much surprised. I was able to build this only after downgrading tensorflow-estimator and tensorflow-tensorboard to 0.14.0 to make `tensorflow-bin` build (#73703). And then test_data_tfp.py would completely fail all four of its tests.
