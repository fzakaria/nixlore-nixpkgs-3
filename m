From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash vs bashInteractive not discoverable
Date: Tue, 09 Apr 2019 13:17:53 +0000
Message-ID: <59209.c481247351@nixpkgs.nixlore.dev>
In-Reply-To: <59209@nixpkgs.nixlore.dev>
References: <59209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59209#issuecomment-481247351
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to reproduce this... how did you accidentially run `bash` instead of `bashInteractive`? Even when I 

```
nix run bash
$ bash
```

everything just works^tm...
