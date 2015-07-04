From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Cannot_download_.narinfos,_Access_Denied_on_hydra.nixos.org_?= =?utf-8?q?=E2=80=93_hydra_down=3F!?=
Date: Sat, 04 Jul 2015 23:15:41 +0000
Message-ID: <8643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8643
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
download-from-binary-cache.pl: could not download ‘https://hydra.nixos.org/m9k62xy1330z99phcb9027ip52vyn80w.narinfo’ (Curl error 22)
```

On server:

```
500 Internal Server Error
Caught exception in Hydra::View::NARInfo->process "cannot open file ‘/home/hydra-server/.keys/hydra.nixos.org-1/secret’: Permission denied at /nix/store/6b5012vqxgiq8dnqnpsdplxgh5axyz1i-hydra-perl-deps/lib/perl5/site_perl/5.20.1/x86_64-linux-thread-multi/Nix/Utils.pm line 37."
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8643
