From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.plotly: 4.6.0 -> 4.7.1
Date: Wed, 27 May 2020 18:30:24 +0000
Message-ID: <88734.r419500292@nixpkgs.nixlore.dev>
In-Reply-To: <88734@nixpkgs.nixlore.dev>
References: <88734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88734#pullrequestreview-419500292
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/88734
6 packages failed to build:
python27Packages.cufflinks python37Packages.optuna python37Packages.qasm2image python37Packages.qiskit python37Packages.scikit-tda python38Packages.scikit-tda

17 packages built:
deeptools python27Packages.chart-studio python27Packages.dash python27Packages.kmapper python27Packages.plotly python37Packages.chart-studio python37Packages.cufflinks python37Packages.dash python37Packages.kmapper python37Packages.plotly python37Packages.qiskit-ibmq-provider python38Packages.chart-studio python38Packages.cufflinks python38Packages.dash python38Packages.kmapper python38Packages.plotly theharvester
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
