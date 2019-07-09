From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: init at 0.1.16
Date: Tue, 09 Jul 2019 04:03:01 +0000
Message-ID: <63738.c509478197@nixpkgs.nixlore.dev>
In-Reply-To: <63738@nixpkgs.nixlore.dev>
References: <63738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63738#issuecomment-509478197
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Chiiruno
I could not make this work:
```
[nix-shell:~/.cache/nix-review/pr-63738]$ cp /nix/store/xz93v8lxlsjqak6r17c8qh7p2cbp07gx-vlang-0.1.12/share/examples/hello_world.v .

[nix-shell:~/.cache/nix-review/pr-63738]$ v hello_world.v 
Looks like you are running V for the first time.
V repo not found. Go to https://vlang.io to download V.zip 
or install V from source.
```
