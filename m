From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] pythonPackages.pymc3: init at 3.2
Date: Thu, 07 Dec 2017 16:41:45 +0000
Message-ID: <32416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32416
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Adds the latest stable version of `pymc3` to Python packages. This is one of the major Bayesian inference libraries (along with `stan`, `BUGS`, `JAGS` and, to a lesser extent, `edward`),

###### Things done

- [ ] Tested using sandboxing 
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested the library
- [x] Fits [CONTRIBUTING.md]

Edit: longer info

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32416
base-commit: e22ba26c7b33cb262e8c393c5fbaea6579100acd
