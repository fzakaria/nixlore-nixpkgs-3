From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] goPackages: fix influxdb8 and related packages
Date: Fri, 19 Jun 2015 11:26:59 +0000
Message-ID: <8404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8404
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to introduce a few packages to make influxdb8 (and related packages) build fine, but now it seems to work. I also updated influxdb 0.9 to newer version.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8404
base-commit: 6f4fbcc9817c8c69a8339a269c2aca9d5db22233
