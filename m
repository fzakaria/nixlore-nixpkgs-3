From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cargoSnapshot uses undefined 'have' command
Date: Fri, 17 Apr 2015 13:53:21 +0000
Message-ID: <7427.c93990353@nixpkgs.nixlore.dev>
In-Reply-To: <7427@nixpkgs.nixlore.dev>
References: <7427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7427#issuecomment-93990353
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, is that what's causing that annoying little issue?

How come I have this issue on my systems, even though I haven't installed cargoSnapshot?

```
$ ls -l /nix/store/*cargo*
ls: cannot access /nix/store/*cargo*: No such file or directory
```

I've had this issue for a few weeks now, and I'm on the stable branch.
