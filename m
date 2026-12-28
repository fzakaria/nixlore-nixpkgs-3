From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/movim: finalPackage pattern + canonicalScheme + systemd-nspawn + fixups
Date: Mon, 28 Dec 2026 19:11:25 +0000
Message-ID: <591174.c8161330702@nixpkgs.nixlore.dev>
In-Reply-To: <591174@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174#issuecomment-8161330702
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228191125.62xzpwCPP_f-ggUcMGCFGz6ztWSElRNXmmimD1A0YLo@z>

```console
$ nix-build --no-out-link -A nixosTests.movim
/nix/store/2j3im6kz6cw1fxf9629ml16857x6bcjl-vm-test-run-movim-ejabberd-h2o
/nix/store/rssvrrqrc40g976awj5vg3cv8b4nclwj-vm-test-run-movim-prosody-nginx
```

Tests build & I am running this patchset on my production machine.
