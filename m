From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixpkgs: poor mans doc blocks wip / rfc / etc
Date: Wed, 20 Sep 2017 14:42:23 +0000
Message-ID: <27394.c330873724@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394#issuecomment-330873724
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if there is a type notation that could be closer to nix code
```
lists.findSingle =
  pred: # (a -> Bool)
  default: # a
  multiple: # a
  ; #=> a
```
