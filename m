From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.pymc3: init at 3.2
Date: Sat, 28 Apr 2018 21:12:39 +0000
Message-ID: <39662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39662
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebase of https://github.com/NixOS/nixpkgs/pull/39660 on master

###### Motivation for this change
`pymc3` is a Bayesian inference library based on Theano

- Adds the latest stable version of `pymc3`
- Updates `patsy` (required by `pymc3`) from `0.3.0` to `0.5.0`.

###### Things done

- [ ] Tested using sandboxing 
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested the library
- [x] Fits [CONTRIBUTING.md]

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39662
base-commit: f5268994be469e66d0967d5a45eccb5e0976f690
