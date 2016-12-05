From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: get rid of bootstrapped-pip
Date: Mon, 05 Dec 2016 11:37:00 +0000
Message-ID: <20917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20917
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since we can install wheels, and wheels are provided for the relevant packages, we can just replace the `src` of the relevant packages to use wheels. That way we can get rid of `bootstrapped-pip`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20917
