From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-info "breaks" on missing NIX_PATH entries
Date: Fri, 24 Aug 2018 15:29:02 +0000
Message-ID: <45588.c415794547@nixpkgs.nixlore.dev>
In-Reply-To: <45588@nixpkgs.nixlore.dev>
References: <45588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45588#issuecomment-415794547
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```15:26 <gchristensen> sphalerite: seems not so bad to me
15:27 <gchristensen> not ideal, but the primary goal being "show some quick details to point a debugger to a problem" it is achieving that with flying colors hehe
15:28 <sphalerite> gchristensen: fair enough haha. Might be nice to collect all the information first, then print it on a single line at the end, that way we don't get the mess. Then again it might happen rarely enough that it doesn't really matter? :p
15:28 <gchristensen> yeah, not sure. it could definitely be better
15:28 <gchristensen> but seems pretty low priority to me
```
