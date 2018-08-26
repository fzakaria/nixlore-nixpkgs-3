From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go_1_11: init at 1.11 and set as default
Date: Sun, 26 Aug 2018 15:04:42 +0000
Message-ID: <45630.c416045278@nixpkgs.nixlore.dev>
In-Reply-To: <45630@nixpkgs.nixlore.dev>
References: <45630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45630#issuecomment-416045278
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45630&attempt_id=d0a80c8f-7776-4236-b1da-4ee14ea6f5c3)

Attempted: go_1_11

The following builds were skipped because they don't evaluate on x86_64-darwin: goa, gopherclient

Partial log (click to expand)
```
applying patch /nix/store/b3ra2sifmzbybchyxrf81fh7bx5m612g-skip-external-network-tests.patch
patching file src/cmd/go/go_test.go
Hunk #1 succeeded at 4948 (offset 2 lines).
patching file src/net/dial_test.go
applying patch /nix/store/hm2jzy93m5sl48alp2dhklz2b592dn9b-skip-nohup-tests.patch
patching file src/os/signal/signal_test.go
Hunk #2 FAILED at 308.
1 out of 2 hunks FAILED -- saving rejects to file src/os/signal/signal_test.go.rej
builder for '/nix/store/k2rh67qmi14cznayf3ay8n1l4ln54wq4-go-1.11.drv' failed with exit code 1
error: build of '/nix/store/k2rh67qmi14cznayf3ay8n1l4ln54wq4-go-1.11.drv' failed
```
