From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] pythonPackages.pymc3 init at 3.2
Date: Sat, 28 Apr 2018 19:12:43 +0000
Message-ID: <39660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39660
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an updated version of https://github.com/NixOS/nixpkgs/pull/32416 rebased onto release-18.03 branch.

###### Motivation for this change
Adds the latest stable version of `pymc3` to Python packages and update `patsy` (required by it) from 0.3.0 to 0.5.0. `pymc3` of the major Bayesian inference libraries (along with `stan`, `BUGS`, `JAGS` and, to a lesser extent, `edward`).

###### Things done

- [ ] Tested using sandboxing 
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested the library
- [x] Fits [CONTRIBUTING.md]

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39660
base-commit: 541116d4d746bfe1f4abd4c42f6efa82868ea73f
