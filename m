From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] a single version attribute for expressions previously using "majorVersion"
Date: Thu, 01 Mar 2018 14:48:26 +0000
Message-ID: <36168.c369614802@nixpkgs.nixlore.dev>
In-Reply-To: <36168@nixpkgs.nixlore.dev>
References: <36168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36168#issuecomment-369614802
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36168&attempt_id=b0cdf196-35c2-4f0c-aef4-aae92b388c2c)

Partial log (click to expand)
```
for x in intro SPOE close-options netscaler-client-ip-insertion-protocol 51Degrees-device-detection DeviceAtlas-device-detection network-namespaces linux-syn-cookies proxy-protocol WURFL-device-detection lua cookie-options architecture management configuration; do \
	install -m 644 doc/$x.txt "/nix/store/ly8avzlpfmhid434cpks1nqi65lhr05v-haproxy-1.7.9/doc/haproxy" ; \
done
post-installation fixup
moving /nix/store/ly8avzlpfmhid434cpks1nqi65lhr05v-haproxy-1.7.9/doc to /nix/store/ly8avzlpfmhid434cpks1nqi65lhr05v-haproxy-1.7.9/share/doc
gzipping man pages under /nix/store/ly8avzlpfmhid434cpks1nqi65lhr05v-haproxy-1.7.9/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ly8avzlpfmhid434cpks1nqi65lhr05v-haproxy-1.7.9/sbin
patching script interpreter paths in /nix/store/ly8avzlpfmhid434cpks1nqi65lhr05v-haproxy-1.7.9
moving /nix/store/ly8avzlpfmhid434cpks1nqi65lhr05v-haproxy-1.7.9/sbin/* to /nix/store/ly8avzlpfmhid434cpks1nqi65lhr05v-haproxy-1.7.9/bin
```
