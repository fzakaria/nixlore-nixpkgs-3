From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust build support: Find Cargo.lock file upwards in tree
Date: Wed, 18 Oct 2017 12:16:35 +0000
Message-ID: <30412.c337571328@nixpkgs.nixlore.dev>
In-Reply-To: <30412@nixpkgs.nixlore.dev>
References: <30412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30412#issuecomment-337571328
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still don't know how I could test this... doing

```
nix-env -iA nixos.my_locally_defined_package -I nixos=/path/to/nixpkgs/nixos -I nixpkgs=/path/to/nixpkgs
```

does not work as intended... or I'm doing something wrong.
