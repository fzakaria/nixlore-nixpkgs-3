From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Makes the -dev output reproducible
Date: Wed, 17 Apr 2019 01:14:25 +0000
Message-ID: <57100.c483899715@nixpkgs.nixlore.dev>
In-Reply-To: <57100@nixpkgs.nixlore.dev>
References: <57100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57100#issuecomment-483899715
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just rebased, built locally.

```
/nix/store/nbhrlpkci5w9h0f3d82q63w1mj3h3zi9-linux-5.0.7
/nix/store/m28ljx582c75svf554xvqpbyd909jhkr-linux-4.19.34
/nix/store/i5rv0ziwb5rv5qi5a21wmnwnz191lmlc-linux-4.4.178
/nix/store/isd0ckmmwpf6ys2lks8ncxp2b4cikcpj-linux-4.14.111
```

Re-ran with --check and they all passed.
