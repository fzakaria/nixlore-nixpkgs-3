From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vogl: init at 2016-05-13
Date: Sun, 19 Mar 2017 02:58:47 +0000
Message-ID: <24002.c287590619@nixpkgs.nixlore.dev>
In-Reply-To: <24002@nixpkgs.nixlore.dev>
References: <24002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24002#issuecomment-287590619
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ndowens, there's a build failure that ends with:
```
error: a ‘aarch64-linux’ is required to build ‘/nix/store/2ssy7xzn086xdbb5lpwhg611ksbmmmvr-options-db.xml.drv’, but I am a ‘x86_64-linux’
```
I'm not sure what to make of it..
