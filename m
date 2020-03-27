From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.scikit-build: fix test bug on python3.8
Date: Fri, 27 Mar 2020 21:32:54 +0000
Message-ID: <83526.c605324311@nixpkgs.nixlore.dev>
In-Reply-To: <83526@nixpkgs.nixlore.dev>
References: <83526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83526#issuecomment-605324311
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Results of ``nixpkgs-review pr 83526``

```
https://github.com/NixOS/nixpkgs/pull/83526
1 package marked as broken and skipped:
python38Packages.qiskit-ibmq-provider

5 package built:
python27Packages.scikit-build python37Packages.qiskit-aer python37Packages.scikit-build python38Packages.qiskit-aer python38Packages.scikit-build
```
``python38Packages.qiskit-ibmq-provider`` fails due to ``python38Packages.uvloop`` disabled on master #78343.
