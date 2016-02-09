From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kbd module: don't setup vconsoles if we are in a container
Date: Tue, 09 Feb 2016 23:21:24 +0000
Message-ID: <12909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12909
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In containers (in my case, OpenVZ containers) there is no actual vconsole, so we shouldn't bother setting it (on OpenVZ this unit fails with errors).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12909
base-commit: a4f5dc8bbf5435dd7bfb1bb6c36c28c6ce775dd3
