From: "mogria" <mogria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ClamAV/clamscan doesn't work
Date: Fri, 13 Jan 2017 15:08:14 +0000
Message-ID: <21006.c272465089@nixpkgs.nixlore.dev>
In-Reply-To: <21006@nixpkgs.nixlore.dev>
References: <21006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21006#issuecomment-272465089
X-GitHub-Login: mogria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the other hand clamd seems to be in the `bin` directory when used with nix-shell (but it uses another build???):

```
[root@nixos:/nix/store]# nix-shell --packages clamav

[nix-shell:/nix/store]$ which clamd
/nix/store/vflqq0rl0z5ck5zwncx2ff5dv27m5c4b-clamav-0.99.2/bin/clamd
```
