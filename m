From: "luke-clifton" <luke-clifton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Bring in krb5 for darwin builds seeing as we use
Date: Tue, 12 Jan 2016 09:40:34 +0000
Message-ID: <12329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12329
X-GitHub-Login: luke-clifton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gsasl did not have GSSAPI mechanism in Darwin because no Kerberos was available.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12329
base-commit: 3b0dc7b2d75ef7308da67dc4e5f98d9ed3f32fe0
