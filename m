From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] file: bump from 5.04 to 5.12
Date: Sun, 17 Feb 2013 13:17:58 +0000
Message-ID: <320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also correct the homepage URL and use 'rec' so that we can refer to the
'name' attribute inside the expression (less duplication).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/320
base-commit: de8a9d676ed7c94ad0741e7e02a6eeda53efebe6
