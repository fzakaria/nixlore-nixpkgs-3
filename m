From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: My DNS setup no longer works.
Date: Sat, 04 Mar 2017 05:20:08 +0000
Message-ID: <23431.c284129052@nixpkgs.nixlore.dev>
In-Reply-To: <23431@nixpkgs.nixlore.dev>
References: <23431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23431#issuecomment-284129052
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also note this from `dmesg`:

```
[84740.426135] audit: type=1400 audit(1488595690.601:195): apparmor="DENIED" operation="open" profile="/nix/store/v0sb
plclh7a9ziprm8m3x3sqyhbw2gra-dnscrypt-proxy-1.9.4/bin/dnscrypt-proxy" name="/dev/random" pid=2101 comm="dnscrypt-proxy
" requested_mask="r" denied_mask="r" fsuid=499 ouid=0
```
