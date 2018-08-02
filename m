From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra evals of nixpkgs:trunk fail (heap size error)
Date: Thu, 02 Aug 2018 12:26:04 +0000
Message-ID: <44354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44354
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For over 24hrs now, hydra evals of  `nixpkgs:trunk` have failed due to what looks (again) like memory-related issues, see https://hydra.nixos.org/jobset/nixpkgs/trunk#tabs-errors

```
hydra-eval-jobs returned signal -1:
restarting hydra-eval-jobs after job 'AMB-plugins.aarch64-linux' because heap size is at 10737418240 bytes
restarting hydra-eval-jobs after job 'AMB-plugins.x86_64-linux' because heap size is at 10737418240 bytes
restarting hydra-eval-jobs after job 'AgdaStdlib.x86_64-linux' because heap size is at 10737418240 bytes
restarting hydra-eval-jobs after job 'CoinMP.aarch64-linux' because heap size is at 10737418240 bytes
...
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44354
