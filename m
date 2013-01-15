From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapPython suffix vs prefix
Date: Tue, 15 Jan 2013 18:25:20 +0000
Message-ID: <264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the wrappers for python programs prefix PYTHONPATH and PATH set in the environment running the wrapper. If we would suffix, it would be possible to override.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264
