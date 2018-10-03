From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osl: 1.9.9 -> 1.9.10
Date: Wed, 03 Oct 2018 20:57:06 +0000
Message-ID: <47742.c426799888@nixpkgs.nixlore.dev>
In-Reply-To: <47742@nixpkgs.nixlore.dev>
References: <47742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47742#issuecomment-426799888
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build itself seems fine:

```
$ nix-shell -p appleseed -p osl -p python27Packages.appleseed
```
