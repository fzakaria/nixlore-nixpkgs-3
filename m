From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proposal/idea: setup-hook that scans for "unexpected" NT_GNU_ABI_TAG values
Date: Wed, 16 May 2018 03:01:29 +0000
Message-ID: <40578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40578
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After investigating #38832, I thought it would be nice to learn from this ("fool me once, shame on you; fool me twice, shame on me") and do at least the simple thing of adding a setup-hook that checks that none of the ELF files (executables/shared libraries) produced by our builds has an unexpected requirement re:kernel minimum version.

Probably wouldn't be too hard to put together, does this sound like a good idea?

Not sure how likely this is to be a problem again, but if nothing else would be nice to ensure we don't have this already in other packages and to avoid regressing in the future :).

Just wanted to make a note of this to get some feedback about this, before I forgot it entirely :).

If it sounds good I can look into it, but am happy to let someone else do so if you're interested :).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40578
