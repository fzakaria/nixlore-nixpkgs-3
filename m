From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix purity of Elixir and Erlang
Date: Mon, 26 Aug 2013 00:46:53 +0000
Message-ID: <865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/865
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bash scripts of elixir contain some references to `erl`. This
patch wraps the scripts and extends PATH so `erl` is available. It also wraps some erlang scripts which depend on `sed` and `awk`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/865
base-commit: 946f219a32c8e776f10e698144427c0a2879d14a
