From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] kubernetes module: authorization improvements
Date: Mon, 12 Dec 2016 00:28:22 +0000
Message-ID: <21088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21088
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Enable ABAC and RBAC autorization for kubernetes by default. Prevent default serviceaccount to have admin privileges.

###### Things done

- Built on platform(s)
   - [x] NixOS
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21088
base-commit: 99bc7f1ea39c9756155f19c183695e171576958a
