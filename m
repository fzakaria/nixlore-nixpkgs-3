From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] podman packages: add passthru tests
Date: Tue, 19 May 2020 00:49:46 +0000
Message-ID: <88106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88106
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to run the podman test automatically whenever one of the packages included in the podman wrapper is modified.

I'm not sure if there is an easier way of achieving this?

Also add `crun` to the podman test.

cc @NixOS/podman

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88106
base-commit: 740f4ba1adb7558e25353bac9356e0840934bbe5
