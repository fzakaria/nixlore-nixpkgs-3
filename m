From: "umazalakain" <umazalakain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Bump InfluxDB to 0.8.3
Date: Thu, 05 Mar 2015 19:28:01 +0000
Message-ID: <6683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6683
X-GitHub-Login: umazalakain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Prevents the automatic creation of shards that was causing too many shards
  being created when used with grafana.
- It's the most recent version that allows updating from 0.7

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6683
base-commit: 329de0fa75814cde4eac1aee7f722eaf6312bd0c
