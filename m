From: "mardambey" <mardambey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to download the oraclejdk package
Date: Wed, 13 Feb 2019 03:30:24 +0000
Message-ID: <47223.c463042973@nixpkgs.nixlore.dev>
In-Reply-To: <47223@nixpkgs.nixlore.dev>
References: <47223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47223#issuecomment-463042973
X-GitHub-Login: mardambey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  nixpkgs.config = { 

    allowUnfree = true;
    oraclejdk.accept_license = true;

  }
```
