From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Automatically use recursive-pth-loader
Date: Wed, 19 Dec 2012 16:52:37 +0000
Message-ID: <222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The recent changes to nixpkgs python allow using an installed library without manually installing runtime dependencies, but only if you have python-recursive-pth-loader in your PYTHONPATH. Ideally the usage of recursive-pth-loader would be transparent to the end-user, is this possible?

@chaoflow @cillianderoiste

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222
