From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: keras.weights: init at 2018-08-06
Date: Mon, 03 Dec 2018 17:37:18 +0000
Message-ID: <50679.c443798435@nixpkgs.nixlore.dev>
In-Reply-To: <50679@nixpkgs.nixlore.dev>
References: <50679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50679#issuecomment-443798435
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hoping to get some feedback on this. Should this go into the `pkgs/applications/science/machine-learning/weights/keras` or should it go into `pkgs/data/machine-learning/weights/keras`?

I understand those weights as being a set of shared well-known values so it is data to me. No need to create too many sub-level though so I'd vote to locate this under
`pkgs/data/machine-learning/keras`
