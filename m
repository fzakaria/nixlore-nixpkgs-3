From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: 2.4.15 -> 3.1-1
Date: Tue, 08 May 2018 15:00:22 +0000
Message-ID: <39616.c387432672@nixpkgs.nixlore.dev>
In-Reply-To: <39616@nixpkgs.nixlore.dev>
References: <39616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39616#issuecomment-387432672
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if open your file with `gnucash26` and then with `gnucash`? webkitgtk-2.4 may be whitelisted by adding the following snippet to `~/.config/nixpkgs/config.nix`:
```
permittedInsecurePackages = [
         "webkitgtk-2.4.11"
       ];
```
