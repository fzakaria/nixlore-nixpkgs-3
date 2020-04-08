From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_0_26: Unbreak build on Darwin
Date: Wed, 08 Apr 2020 22:46:46 +0000
Message-ID: <84614.r390382300@nixpkgs.nixlore.dev>
In-Reply-To: <84614@nixpkgs.nixlore.dev>
References: <84614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84614#pullrequestreview-390382300
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nixpkgs-review on x86_64-darwin:
```
5 package marked as broken and skipped:
python37Packages.baselines python37Packages.graph_nets python37Packages.mask-rcnn python37Packages.optuna python37Packages.rl-coach

5 package failed to build:
python37Packages.arviz python37Packages.edward python37Packages.tensorflow python37Packages.tensorflow-probability python37Packages.tflearn

1 package built:
bazel_0
```

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
