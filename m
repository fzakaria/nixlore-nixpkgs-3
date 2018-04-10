From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is there a way to build Bootstrap on NixOS?
Date: Tue, 10 Apr 2018 15:10:02 +0000
Message-ID: <38683.c380136428@nixpkgs.nixlore.dev>
In-Reply-To: <38683@nixpkgs.nixlore.dev>
References: <38683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38683#issuecomment-380136428
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There definitely is room for improvement here. But, for something like this, it's common to just use nix-shell:

```
nix-shell -p nodejs ruby zlib libiconv
```

And things should install.
