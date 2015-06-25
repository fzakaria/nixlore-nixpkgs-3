From: "oconnorr" <oconnorr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cassandra: add procps depencency
Date: Thu, 25 Jun 2015 21:59:46 +0000
Message-ID: <8512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8512
X-GitHub-Login: oconnorr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

${cassandra}/conf/cassandra-env.sh calls free program on Linux systems in calculate_heap_sizes().

Adding procps to the path makes the free program available.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8512
base-commit: 55d7d52d1373fa46304ba82438953d38e57f3405
