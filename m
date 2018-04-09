From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] asciidoctor: 1.5.6.1 -> 1.5.6.2, also add mathematical and coderay
Date: Mon, 09 Apr 2018 10:52:11 +0000
Message-ID: <38640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38640
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`asciidoctor-mathematical` requires a few system dependencies to compile,
and some of these are not linked correctly into the resulting shared
object, so these are handled manually.

`asciidoctor-mathematical` and `coderay` are necessary to compile the
vulkan specification documentation.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38640
base-commit: 3458776bb1f5b5cf645428cd8ab35f70fd43199e
