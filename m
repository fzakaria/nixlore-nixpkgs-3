From: "mamueller" <mamueller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netcdffortran-mpi
Date: Fri, 23 Aug 2019 12:42:25 +0000
Message-ID: <67340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67340
X-GitHub-Login: mamueller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed a version of netcdffortran that was capable of parallel IO.
After a day of writing my own nix-expressions I found out that I only have to call the original function with netcdf-mpi and hdf5-mpi. So I suggest a small change in top-level/all-packages.nix which I put in a pull request.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67340
