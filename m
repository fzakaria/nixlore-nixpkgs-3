From: "ragnard" <ragnard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mesos-slave: Docker optional & IP address configurable
Date: Fri, 10 Apr 2015 08:32:49 +0000
Message-ID: <7302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7302
X-GitHub-Login: ragnard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two minor improvements:
- Usage of docker containerizer is currently hardcoded, this PR makes it optional.
- Make IP address to listen on part of service configuration

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7302
base-commit: 4d12ea8311c8a55bd905ed4b9d5480481c4c3726
