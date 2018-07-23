From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Latest neomutt is unable to send email
Date: Mon, 23 Jul 2018 14:53:53 +0000
Message-ID: <44018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44018
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The latest neomutt as introduced in 2ee14993255 is unable to send emails. With ```sendmail = path_to_msmtp_wrapper_script```, nothing happens when sending. The script is simply never called. Reverting that commit makes everything OK again.

@cstrahan @erikryb @jfrankenau @vrthra

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.4, NixOS, 18.09.git.ad8aa1afa76M (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44018
