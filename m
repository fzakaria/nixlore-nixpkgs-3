From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_error:_file_=E2=80=98nixpkgs/nixos=E2=80=99_was_not_found_i?= =?utf-8?q?n_the_Nix_search_path_(add_it_using_$NIX=5FPATH_or_-I)?=
Date: Wed, 30 Aug 2017 20:02:55 +0000
Message-ID: <28763.c326102899@nixpkgs.nixlore.dev>
In-Reply-To: <28763@nixpkgs.nixlore.dev>
References: <28763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28763#issuecomment-326102899
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I did was manually edit the channels configuration file to have:

```
https://nixos.org/channels/nixos-17.03 stable
```

Not realizing that would break it.
Might be a good idea to have some check for this type of error in Nix and give a better error message as I seen similar errors on google but with no fix.
