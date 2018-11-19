From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: keras.weights: init at 2018-08-06
Date: Mon, 19 Nov 2018 07:10:08 +0000
Message-ID: <50679.c439792458@nixpkgs.nixlore.dev>
In-Reply-To: <50679@nixpkgs.nixlore.dev>
References: <50679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50679#issuecomment-439792458
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hoping to get some feedback on this. Should this go into the `pkgs/applications/science/machine-learning/weights/keras` or should it go into `pkgs/data/machine-learning/weights/keras`?

And how should the access path be based on?

```
machineLearningWeights.keras.resnet50
```

Also what about all the variations that can occur?
