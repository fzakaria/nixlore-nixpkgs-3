From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] geany: clean up and switch to GTK3
Date: Wed, 27 Nov 2019 23:06:53 +0000
Message-ID: <74387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74387
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GTK 2 has been deprecated for ages now.

Also split the outputs and convert geany-with-vte to symlinkJoin for easier merging.

Closes: https://github.com/NixOS/nixpkgs/pull/53409

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74387
base-commit: a568a03674b8a82d16ff3e91da9b089727d3a0d6
