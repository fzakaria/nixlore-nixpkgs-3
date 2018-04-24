From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: krb5Full has lots of "non-dev" binaries in the dev output
Date: Tue, 24 Apr 2018 19:00:07 +0000
Message-ID: <39424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39424
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow it seems like `kinit` ended up in the `krb5Full.dev` output rather than its `.out` output, which seems unexpected to me. @vcunat I think you were the last one in that space. Was that intentional?

(this is true on both 18.03 and master as far as I can tell)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39424
