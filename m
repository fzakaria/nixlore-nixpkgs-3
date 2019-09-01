From: "sorbits" <sorbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] remind: Improve usage on macOS and Windows
Date: Sun, 01 Sep 2019 07:43:02 +0000
Message-ID: <67870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67870
X-GitHub-Login: sorbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The default version of remind has a 5 second delay for each invocation when running on macOS or Windows.

###### Things done

This patch removes the delay.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67870
base-commit: 8e814a802bfecb9b53acd89b03c4cca0588eddce
