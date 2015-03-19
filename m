From: "ragnard" <ragnard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Duplicate package for Apache Kafka
Date: Thu, 19 Mar 2015 10:43:42 +0000
Message-ID: <6892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6892
X-GitHub-Login: ragnard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

While updating the version for the Apache Kafka package that I maintain, I noticed a duplicate of this package was added recently.

apache-kafka (original):
https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/apache-kafka/default.nix
(also used by the nixos service: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/apache-kafka.nix)

kafka (duplicate):
https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/kafka/default.nix

The latter was added in this PR:
https://github.com/NixOS/nixpkgs/pull/6121

I'm not sure what the policy for this is but having duplicate packages seem confusing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6892
