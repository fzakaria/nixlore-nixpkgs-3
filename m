From: "adamnovak" <adamnovak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build of bootstrap-stage0-binutils-wrapper, required for more or less every other package, fails due to failure to chmod things
Date: Thu, 31 May 2018 23:25:32 +0000
Message-ID: <41341.c393713360@nixpkgs.nixlore.dev>
In-Reply-To: <41341@nixpkgs.nixlore.dev>
References: <41341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41341#issuecomment-393713360
X-GitHub-Login: adamnovak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My nix store and var directory permissions look like:

```
drwxr-sr-x 12 anovak cgl 28K May 31 16:20 store
drwxr-sr-x  4 anovak cgl  40 May 31 11:33 var
```
