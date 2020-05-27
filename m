From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Group packages by language/builder via dummy maintainer
Date: Wed, 27 May 2020 12:24:28 +0000
Message-ID: <89017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89017
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to sort these by language/builder for repology, e.g. being able to see which rust packages are outdated.

cc @grahamc @Infinisil 

I don't think this will cause any problems with ofborg, rfc33 or the github id checks?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89017
base-commit: dfc39d7ae69684bcb3e882a491c4172b5bf3a6fd
