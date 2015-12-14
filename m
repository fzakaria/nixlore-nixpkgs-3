From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Remove PATH assumption from fhs-userenv.
Date: Mon, 14 Dec 2015 16:16:55 +0000
Message-ID: <11710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11710
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously is was assumed that bash was in the path when calling the
environment setup script. This changes all of the references of bash to
be absolute paths so that the user doesn't have to worry about the
environment they call it with.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11710
base-commit: 9688c39709d3113bcc6c34e89a55f7663cc108bf
