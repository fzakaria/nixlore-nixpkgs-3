From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.diofant: init at 0.10.0
Date: Mon, 22 Jul 2019 07:06:30 +0000
Message-ID: <65234.c513668023@nixpkgs.nixlore.dev>
In-Reply-To: <65234@nixpkgs.nixlore.dev>
References: <65234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65234#issuecomment-513668023
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix review pr` on Darwin gives the following error (the same would most likely occur on Linux/NixOS):

```
  ERROR: Diofant requires Python '>=3.5' but the running Python is 2.7.16
```

The package should be disabled on Python 2.7.
