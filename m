From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamspeak_client is broken in master
Date: Wed, 14 Mar 2018 18:42:32 +0000
Message-ID: <36793.c373132488@nixpkgs.nixlore.dev>
In-Reply-To: <36793@nixpkgs.nixlore.dev>
References: <36793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36793#issuecomment-373132488
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, that's why I made the PR....

You can try what worked for me with:
```console
$ nix-env -f https://github.com/dtzWill/nixpkgs/archive/fix/teamspeak-qt56-18.03.tar.gz -iA teamspeak_client
```
