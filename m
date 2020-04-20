From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uniutils: init @ 2.27
Date: Mon, 20 Apr 2020 17:19:02 +0000
Message-ID: <85540.r396656464@nixpkgs.nixlore.dev>
In-Reply-To: <85540@nixpkgs.nixlore.dev>
References: <85540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85540#pullrequestreview-396656464
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Care to add `outputs = [ "out" "man" ]`?

;) unifuzz is weird.

```
[nix-shell:~/.cache/nixpkgs-review/pr-85540-1]$ echo üöïßœáðïúó | /nix/store/j2np9939p4jv3ay506p484hg1460br35-uniutils-2.27/bin/utf8lookup
/nix/store/j2np9939p4jv3ay506p484hg1460br35-uniutils-2.27/bin/utf8lookup: line 12: ascii2binary: command not found
```

Thanks for this packaging, interesting programs :)
