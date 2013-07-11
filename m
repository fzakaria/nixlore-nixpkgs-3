From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: meta.license and meta.licenses standardisation
Date: Thu, 11 Jul 2013 08:34:16 +0000
Message-ID: <739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/739
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to standardize and document this. The current contents in nixpkgs manual seems obsolete (section 4.2).

I suggest at least these should be standardized:
- preference for usage of `lib.licenses.*` instead of the choice from some strings,
- meta.licenses semantics (any license at your choice, or different parts under different licenses?).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/739
