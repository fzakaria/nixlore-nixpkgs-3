From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haveged module: clean up service configuration
Date: Sun, 11 Sep 2016 13:22:02 +0000
Message-ID: <18513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18513
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I felt inspired to simplify the haveged service description slightly and in the processes ended up making it larger. In any case, this switches from the forking service type to simple by running haveged in the foreground. It also restricts the execution environment a bit (these are inspired by the Debian service file).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18513
base-commit: 2b0eace6cf021eed7123fb828483a00c95796829
