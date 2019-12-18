From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash 5.0p9 -> 5.0p11
Date: Wed, 18 Dec 2019 03:38:15 +0000
Message-ID: <75301.c566853022@nixpkgs.nixlore.dev>
In-Reply-To: <75301@nixpkgs.nixlore.dev>
References: <75301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75301#issuecomment-566853022
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not flagging this as a thing to change (as part of the review process) because it doesn't appear to be related to this PR (presumably existed before it), but do you know what's going on with the build logs referencing an older version of bash?

Specifically referring to the line:

```
substituteStream(): WARNING: pattern '/nix/store/m7g5jss6wkwx7b8m2x7qg3wdb4x0whw6-bash-4.4-p23/bin/bash' doesn't match anything in file '/nix/store/y16q3sapa9v9hiyw11iad8nrj1jrzmr2-bash-interactive-5.0-p11/bin/bashbug'
```
