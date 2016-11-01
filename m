From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mercurial: drop support for hgk GUI extension
Date: Tue, 01 Nov 2016 15:35:48 +0000
Message-ID: <20059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20059
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hgk extension (which requires Tk) is [unloved feature](https://www.mercurial-scm.org/wiki/HgkExtension) in mercurial and [wasn't updated 19 months](https://www.mercurial-scm.org/repo/hg/log/tip/contrib/hgk). Maybe it is a good idea to remove hgk from default mercurial installation, as we already have packaged TortoiseHg.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20059
