From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: failures due to distutils.cfg
Date: Fri, 08 Sep 2017 06:53:03 +0000
Message-ID: <29103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29103
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

b73e3bfafd42dbc9caca2eae918ce936c9471c23 reintroduced `distutils.cfg` to prevent impurities during build when not using a sandbox.

This affected the build/testing of certain packages, like e.g. `mccabe` in #29037.

## Technical details

- master at 56c56fb414861636ad7faf5dcf9e80142a46db2b
- 17.09 at 32f2eadbe498644342fff95ac3aa1b6326667173

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29103
