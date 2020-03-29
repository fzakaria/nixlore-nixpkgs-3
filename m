From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `stdenv.isStatic` to check whether we're creating a static build?
Date: Sun, 29 Mar 2020 09:32:13 +0000
Message-ID: <83664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83664
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Several times now I've needed to add a patch conditional on whether we're creating a static build. Thus far, the way has been to add a parameter `static` and set it to `true` in `static.nix`. This gets messy in certain cases, such as Python that references itself.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83664
