From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] quagga module: Use a deep merge via imports instead of the shallow merge
Date: Fri, 06 Jul 2018 02:14:44 +0000
Message-ID: <43094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43094
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The deep merge caused all the options to be unset when generating docs, unless quagga was enabled.

Using imports, instead, properly allows the documentation to be generated.

cc @tavyc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43094
base-commit: 81686434bfa218ad8713ba2ed4e9ce5b51207851
