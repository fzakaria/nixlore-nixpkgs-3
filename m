From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow: 1.9.0 -> 1.11.0
Date: Mon, 15 Oct 2018 12:49:04 +0000
Message-ID: <45709.c429840144@nixpkgs.nixlore.dev>
In-Reply-To: <45709@nixpkgs.nixlore.dev>
References: <45709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45709#issuecomment-429840144
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45709&attempt_id=922b1c72-0120-4b69-a7f6-e8a99dc00214)

Attempted: python3.pkgs.tensorflow

The following builds were skipped because they don't evaluate on x86_64-darwin: python2.pkgs.tensorflow

Partial log (click to expand)
```
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0mhr5rrfa8n3kan0san1crjr3ijj7jmg-python3.6-tensorflow-1.11.0/lib  /nix/store/0mhr5rrfa8n3kan0san1crjr3ijj7jmg-python3.6-tensorflow-1.11.0/bin
patching script interpreter paths in /nix/store/0mhr5rrfa8n3kan0san1crjr3ijj7jmg-python3.6-tensorflow-1.11.0
/nix/store/0mhr5rrfa8n3kan0san1crjr3ijj7jmg-python3.6-tensorflow-1.11.0/lib/python3.6/site-packages/tensorflow/aux-bin/tflite_convert: interpreter directive changed from "/usr/bin/env python" to "/nix/store/8rw1vq2k50g7jgniskzs51qjb47w8nhz-python3-3.6.6/bin/python"
wrapping `/nix/store/0mhr5rrfa8n3kan0san1crjr3ijj7jmg-python3.6-tensorflow-1.11.0/bin/freeze_graph'...
wrapping `/nix/store/0mhr5rrfa8n3kan0san1crjr3ijj7jmg-python3.6-tensorflow-1.11.0/bin/saved_model_cli'...
wrapping `/nix/store/0mhr5rrfa8n3kan0san1crjr3ijj7jmg-python3.6-tensorflow-1.11.0/bin/tflite_convert'...
wrapping `/nix/store/0mhr5rrfa8n3kan0san1crjr3ijj7jmg-python3.6-tensorflow-1.11.0/bin/toco'...
wrapping `/nix/store/0mhr5rrfa8n3kan0san1crjr3ijj7jmg-python3.6-tensorflow-1.11.0/bin/toco_from_protos'...
/nix/store/0mhr5rrfa8n3kan0san1crjr3ijj7jmg-python3.6-tensorflow-1.11.0
```
