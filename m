From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: albert is not working: no result for queries
Date: Fri, 10 Mar 2017 18:07:38 +0000
Message-ID: <23710.c285741691@nixpkgs.nixlore.dev>
In-Reply-To: <23710@nixpkgs.nixlore.dev>
References: <23710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23710#issuecomment-285741691
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue. 

It does seem to work if I pass the location path of the plugin directory manually:
```
 albert -p /nix/store/282n5p1ic2ia5gdagl1swkyv8gm40mlp-albert-0.9.3/lib/albert/plugins/
```
