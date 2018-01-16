From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LibreOffice Writer Spellcheck Does Not Work
Date: Tue, 16 Jan 2018 17:12:51 +0000
Message-ID: <33944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33944
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When editing a document in Writer, the spellchecker does not catch any mistakes.  Even with `hunspell` installed.


### Steps to reproduce
1. Open LibreOffice Writer.
2. Start typing misspelled words.
3. Observe that there are no squiggly red underline for the misspelled words.
4. Hit F7 or click on Tools -> Spelling and Grammar...
5. Observe a popup that says "The spellcheck is complete.", click "OK" and observe that no misspellings are detected.
6. Install `hunspell` and `hunspellDicts.en-us`, repeat the above steps and observe that the problem still exists.


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.73, NixOS, 18.03pre124015.f59a0f7f1a6 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre125130.3a763b91963"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33944
