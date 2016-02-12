From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Use BlueZ 5 by default, update blueman
Date: Fri, 12 Feb 2016 19:55:14 +0000
Message-ID: <12960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12960
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that we have https://github.com/NixOS/nixpkgs/pull/12683 merged, we should start building with BlueZ 5 by default. I've also updated blueman (the new version supports BlueZ 5) and fixed ObexFS. Tested with `nox-review wip`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12960
base-commit: 5deeb7b18dbc979ed4a3cb8871cf8996cd4f751e
