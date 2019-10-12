From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.mattermost-api fails to build
Date: Sat, 12 Oct 2019 03:53:36 +0000
Message-ID: <42392.c541281312@nixpkgs.nixlore.dev>
In-Reply-To: <42392@nixpkgs.nixlore.dev>
References: <42392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42392#issuecomment-541281312
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is now resolved, please close this.

To verify
```
$ nix-build '<nixpkgs>' -A haskellPackages.mattermost-api -I nixpkgs=https://github.com/NixOS/nixpkgs/tarball/master
/nix/store/ara9ks42p1krb9c9dhgpd60270m3byh1-mattermost-api-50200.2.0
```
