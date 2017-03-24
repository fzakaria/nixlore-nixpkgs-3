From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm fails to start on 17.03, master
Date: Fri, 24 Mar 2017 00:32:59 +0000
Message-ID: <24246.c288900551@nixpkgs.nixlore.dev>
In-Reply-To: <24246@nixpkgs.nixlore.dev>
References: <24246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24246#issuecomment-288900551
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test actually completes in 22 secs here:
```
nix-build sddm-test.nix --check  1.06s user 0.11s system 5% cpu 22.853 total
```
