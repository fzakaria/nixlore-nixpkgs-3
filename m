From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: Identifies the snippet that failed
Date: Sun, 02 Sep 2018 18:28:43 +0000
Message-ID: <44526.c417949778@nixpkgs.nixlore.dev>
In-Reply-To: <44526@nixpkgs.nixlore.dev>
References: <44526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44526#issuecomment-417949778
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the more verbose output, but maybe it'd be tolerable if it was one line:

```
activating: resolvconf, setup-opegnl, 
```

which was appended to until done.
