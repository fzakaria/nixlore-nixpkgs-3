From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Updated smartgithg to version `6.5.7`.
Date: Wed, 29 Apr 2015 23:13:05 +0000
Message-ID: <7595.c97611695@nixpkgs.nixlore.dev>
In-Reply-To: <7595@nixpkgs.nixlore.dev>
References: <7595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7595#issuecomment-97611695
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deleted the pre-fetched store path:

```
nix-store --delete /nix/store/4zxnlfzjs55ylzm6fchfzwi0h8sim9l5-smartgit-generic-6_5_7.tar.gz
```

and reinstalled the package. It now works perfectly.
