From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snort: 2.9.8.2 -> 2.9.11.1
Date: Wed, 28 Feb 2018 04:16:27 +0000
Message-ID: <36026.c369116351@nixpkgs.nixlore.dev>
In-Reply-To: <36026@nixpkgs.nixlore.dev>
References: <36026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36026#issuecomment-369116351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36026&attempt_id=e5190dae-53e8-44e5-a87e-be7e613105ec)

Partial log (click to expand)
```
shrinking /nix/store/qan26dfxzzbh27cd91hcvad69ls7xnhw-snort-2.9.11.1/lib/snort_dynamicpreprocessor/libsf_dns_preproc.so.0.0.0
shrinking /nix/store/qan26dfxzzbh27cd91hcvad69ls7xnhw-snort-2.9.11.1/lib/snort_dynamicpreprocessor/libsf_sip_preproc.so.0.0.0
shrinking /nix/store/qan26dfxzzbh27cd91hcvad69ls7xnhw-snort-2.9.11.1/lib/snort_dynamicpreprocessor/libsf_imap_preproc.so.0.0.0
shrinking /nix/store/qan26dfxzzbh27cd91hcvad69ls7xnhw-snort-2.9.11.1/lib/snort_dynamicpreprocessor/libsf_dnp3_preproc.so.0.0.0
shrinking /nix/store/qan26dfxzzbh27cd91hcvad69ls7xnhw-snort-2.9.11.1/lib/snort_dynamicengine/libsf_engine.so.0.0.0
gzipping man pages under /nix/store/qan26dfxzzbh27cd91hcvad69ls7xnhw-snort-2.9.11.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qan26dfxzzbh27cd91hcvad69ls7xnhw-snort-2.9.11.1/lib  /nix/store/qan26dfxzzbh27cd91hcvad69ls7xnhw-snort-2.9.11.1/bin 
patching script interpreter paths in /nix/store/qan26dfxzzbh27cd91hcvad69ls7xnhw-snort-2.9.11.1
checking for references to /tmp/nix-build-snort-2.9.11.1.drv-0 in /nix/store/qan26dfxzzbh27cd91hcvad69ls7xnhw-snort-2.9.11.1...
```
