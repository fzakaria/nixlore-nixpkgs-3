From: "tviti" <tviti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should HDF5 be unmarked as broken on Darwin?
Date: Wed, 12 Feb 2020 23:11:02 +0000
Message-ID: <79952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79952
X-GitHub-Login: tviti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package was [marked as broken](https://github.com/nixos/nixpkgs/commit/8836c4d71b13a3052fc5f360a987dea859c9bf5e) on macOS (w/ gfortran) in 2017, but as far as I can tell the issue encountered then (based on the associated [hydra build log](https://hydra.nixos.org/build/62044922/nixlog/1)) is no longer a problem ([if I re-enable it](https://github.com/tviti/nixpkgs/commit/5933a0699cfaeab19f19a04f265e824bc20d0539), the compilation plows through the section where it would normally throw an error).

I admittedly haven't done a whole lot of testing to see if something more subtle
could be amiss.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79952
