From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9copy: init at 3.0.3
Date: Fri, 26 Jun 2015 06:58:06 +0000
Message-ID: <8435.c115552274@nixpkgs.nixlore.dev>
In-Reply-To: <8435@nixpkgs.nixlore.dev>
References: <8435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8435#issuecomment-115552274
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like travis passed, but now it doesn't evaluate. Where's this `scope` variable? Someone deleted it in the while?

```
error: undefined variable ‘scope’ at "/home/user/nixpkgs/pkgs/applications/video/k9copy/default.nix":38:5
```
