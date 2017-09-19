From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] elk: 5.5.2 -> 5.6.1
Date: Tue, 19 Sep 2017 08:57:24 +0000
Message-ID: <29560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29560
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:

* https://www.elastic.co/guide/en/elasticsearch/reference/5.6/release-notes-5.6.1.html
* https://www.elastic.co/guide/en/logstash/5.6/logstash-5-6-1.html
* https://www.elastic.co/guide/en/kibana/current/release-notes-5.6.1.html

The following succeeds: `nix-build nixos/release.nix -A tests.elk`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29560
base-commit: add7faf539a4bff2e8071000831b02bbb8742c11
