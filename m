From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitweb: add gitwebTheme option
Date: Sat, 14 Apr 2018 11:02:49 +0000
Message-ID: <38918.c381321305@nixpkgs.nixlore.dev>
In-Reply-To: <38918@nixpkgs.nixlore.dev>
References: <38918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38918#issuecomment-381321305
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this option should be added to the package first (it alters the package after all), so that we can do
```
pkgs.gitweb.override {
  gitwebTheme = true;
}
```
