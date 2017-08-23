From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] elk: 5.4.2 -> 5.5.2
Date: Wed, 23 Aug 2017 00:06:10 +0000
Message-ID: <28489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28489
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:

* https://www.elastic.co/guide/en/elasticsearch/reference/5.5/release-notes-5.5.2.html
* https://www.elastic.co/guide/en/logstash/5.5/logstash-5-5-2.html
* https://www.elastic.co/guide/en/kibana/current/release-notes-5.5.2.html

The test `nix-build nixos/release.nix -A tests.elk` completes successfully:

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28489
base-commit: f1514a5876ef78d45fda94121985f2150abe0774
