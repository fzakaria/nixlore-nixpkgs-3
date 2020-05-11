From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.plotly: 4.4.1 -> 4.6.0
Date: Mon, 11 May 2020 19:04:46 +0000
Message-ID: <87402.r409449802@nixpkgs.nixlore.dev>
In-Reply-To: <87402@nixpkgs.nixlore.dev>
References: <87402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87402#pullrequestreview-409449802
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/87402
9 packages failed to build:
python27Packages.cufflinks python27Packages.dash python37Packages.dash python37Packages.optuna python37Packages.qasm2image python37Packages.qiskit python37Packages.scikit-tda python38Packages.dash python38Packages.scikit-tda

14 packages built:
deeptools python27Packages.chart-studio python27Packages.kmapper python27Packages.plotly python37Packages.chart-studio python37Packages.cufflinks python37Packages.kmapper python37Packages.plotly python37Packages.qiskit-ibmq-provider python38Packages.chart-studio python38Packages.cufflinks python38Packages.kmapper python38Packages.plotly theharvester
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
