From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Remove types.functionTo
Date: Fri, 29 Aug 2014 20:49:05 +0000
Message-ID: <3866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3866
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A function is not a trivial concept, and the default value cannot be properly documented.  As such, we should avoid using them as value of options.

The option `environment.profileRelativeEnvVars` represents the most common use case of `environment.profileVariables`, without using `types.functionTo`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3866
base-commit: 388b7baa735612aab9080b0c612e3a5085912207
