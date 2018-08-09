From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man pages no longer available
Date: Thu, 09 Aug 2018 17:07:08 +0000
Message-ID: <15392.c411829215@nixpkgs.nixlore.dev>
In-Reply-To: <15392@nixpkgs.nixlore.dev>
References: <15392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15392#issuecomment-411829215
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did this ever get resolved?

```
$ nix-shell -p manpages --run 'man memcpy'
No manual entry for memcpy
$ nix-shell -p manpages.docdev --run 'man memcpy'
error: attribute 'docdev' missing, at (string):1:94
```
