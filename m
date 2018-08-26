From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go_1_11: init at 1.11 and set as default
Date: Sun, 26 Aug 2018 16:53:36 +0000
Message-ID: <45630.c416052540@nixpkgs.nixlore.dev>
In-Reply-To: <45630@nixpkgs.nixlore.dev>
References: <45630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45630#issuecomment-416052540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45630&attempt_id=a57e8f1f-6597-4d34-8432-ac2ad326dac1)

Attempted: docker, kubernetes

Partial log (click to expand)
```
2018/08/26 17:45:33 WARN: man/src/trust.md does not exist, skipping
2018/08/26 17:45:33 WARN: man/src/volume/prune.md does not exist, skipping
2018/08/26 17:45:33 WARN: man/src/volume/rm.md does not exist, skipping
Generate legacy manpages
post-installation fixup
patching script interpreter paths in /nix/store/39wkfwyj4j3iyg627qnnzj2hn73wcxnf-docker-18.06.1-ce
gzipping man pages under /nix/store/vgc39hdz1bzflmz2zqgfhnzc0spqcrjj-docker-18.06.1-ce-man/share/man/
patching script interpreter paths in /nix/store/vgc39hdz1bzflmz2zqgfhnzc0spqcrjj-docker-18.06.1-ce-man
/nix/store/39wkfwyj4j3iyg627qnnzj2hn73wcxnf-docker-18.06.1-ce
/nix/store/g8kax50im9k9fz8c37xx1w7n5l3vqvci-kubernetes-1.10.5
```
