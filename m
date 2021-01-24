From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG: No pinentry
Date: Sun, 24 Jan 2021 08:22:24 +0000
Message-ID: <35464.c766310344@nixpkgs.nixlore.dev>
In-Reply-To: <35464@nixpkgs.nixlore.dev>
References: <35464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35464#issuecomment-766310344
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

had to restart the `gpg-agent`

```
nix-shell -p killall --run 'killall --wait gpg-agent'
```
