From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Bundler env bins
Date: Sat, 08 Oct 2016 21:35:54 +0000
Message-ID: <19180.c252449747@nixpkgs.nixlore.dev>
In-Reply-To: <19180@nixpkgs.nixlore.dev>
References: <19180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19180#issuecomment-252449747
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nox-review -k wip --against upstream/master
Building in /tmp/nox-review-ctlu0urr: lolcat fpm asciidoctor fluentd
these derivations will be built:
  /nix/store/lb8rppwabh7dlcsb2zl9d1al357si6m3-asciidoctor-1.5.4.drv
building path(s) ‘/nix/store/2srdp0i9mi56bhz767qhxcq9kxfjzvpn-asciidoctor-1.5.4’
created 124 symlinks in user environment
/nix/store/57vsxxs0zw497wpg0pws118qcwqynh4z-lolcat-42.1.0
/nix/store/wh9xkv561i43bslb1lyqlap9yspccxjp-fpm-1.6.2
/nix/store/2srdp0i9mi56bhz767qhxcq9kxfjzvpn-asciidoctor-1.5.4
/nix/store/2sfa52sildipyifhxhgr9b01h6bxxnc7-fluentd-0.14.0
Result in /tmp/nox-review-ctlu0urr
total 4
lrwxrwxrwx 1 zimbatm users 57 Oct  8 22:33 result -> /nix/store/57vsxxs0zw497wpg0pws118qcwqynh4z-lolcat-42.1.0
lrwxrwxrwx 1 zimbatm users 53 Oct  8 22:33 result-2 -> /nix/store/wh9xkv561i43bslb1lyqlap9yspccxjp-fpm-1.6.2
lrwxrwxrwx 1 zimbatm users 61 Oct  8 22:33 result-3 -> /nix/store/2srdp0i9mi56bhz767qhxcq9kxfjzvpn-asciidoctor-1.5.4
lrwxrwxrwx 1 zimbatm users 58 Oct  8 22:33 result-4 -> /nix/store/2sfa52sildipyifhxhgr9b01h6bxxnc7-fluentd-0.14.0
```
