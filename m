From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlays should not require default.nix
Date: Sat, 07 Oct 2017 10:56:14 +0000
Message-ID: <30159.c334926870@nixpkgs.nixlore.dev>
In-Reply-To: <30159@nixpkgs.nixlore.dev>
References: <30159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30159#issuecomment-334926870
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fridh oh that was a dense moment by me. :woman_facepalming:

@dermetfan ok so it works for me with the same technical details as you (ran from a nixpkgs tree checked out at aebdc89):

``` shell
$ nix-prefetch-url -A wget.src
downloading ‘http://ftpmirror.gnu.org/wget/wget-1.19.1.tar.xz’... [1755/2062 KiB, 305.7 KiB/s]
path is ‘/nix/store/2s5kb131v8fd27ws3ch5f957mq5vs1qn-wget-1.19.1.tar.xz’
1ljcfhbkdsd0zjfm520rbl1ai62fc34i7c45sfj244l8f6b0p58c
```

(I don't have a `~/.config/nixpkgs/overlays/default.nix`.)
