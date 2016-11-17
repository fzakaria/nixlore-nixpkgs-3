From: "phanimahesh" <phanimahesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broken package: salt
Date: Thu, 17 Nov 2016 06:09:16 +0000
Message-ID: <20458.c261164034@nixpkgs.nixlore.dev>
In-Reply-To: <20458@nixpkgs.nixlore.dev>
References: <20458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20458#issuecomment-261164034
X-GitHub-Login: phanimahesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no output. Can you share your nix path for salt so that I can try out the exact same version?

```
$ /nix/store/6qpf35hsvaz7mwb0ybhzyfg955kv5x7l-salt-2016.3.3/bin/salt
zsh: segmentation fault (core dumped)  /nix/store/6qpf35hsvaz7mwb0ybhzyfg955kv5x7l-salt-2016.3.3/bin/salt
```
