From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Python module tables
Date: Sun, 22 Jun 2014 18:12:57 +0000
Message-ID: <3056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3056
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the python module [tables](http://www.pytables.org/moin). It is an optional dependency to [pandas](http://pandas.pydata.org/pandas-docs/stable/install.html#optional-dependencies) for reading/writing hdf5 archives.

I've also added [numexpr](https://github.com/pydata/numexpr), which is a dependency for tables, and updated hdf5, and pandas.

I've added optional dependencies to hdf5. One is zlib, the other is szip. The former is required by tables.

Last, I fixed the source hash for szip.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3056
base-commit: 2eea864503cf26957e8c4c0b0471783fc139458e
