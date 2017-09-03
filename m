From: "mjhoy" <mjhoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Nix on OS X
Date: Sun, 03 Sep 2017 01:20:06 +0000
Message-ID: <18506.c326778364@nixpkgs.nixlore.dev>
In-Reply-To: <18506@nixpkgs.nixlore.dev>
References: <18506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18506#issuecomment-326778364
X-GitHub-Login: mjhoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin yes... just updated, 799435b7ca

hmm. I assumed it's related but maybe not. I get the following halfway through running `make` in ghc:

```
CTimespec.hsc:17:15: error: use of undeclared identifier 'clockid_t'
    hsc_type (clockid_t);
              ^
```
