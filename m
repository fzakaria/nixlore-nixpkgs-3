From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-locatedb service is not processing /nix/store
Date: Thu, 23 Mar 2017 21:23:36 +0000
Message-ID: <24249.c288864494@nixpkgs.nixlore.dev>
In-Reply-To: <24249@nixpkgs.nixlore.dev>
References: <24249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24249#issuecomment-288864494
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is by design. From "man configuration.nix":

```
services.locate.includeStore
           Whether to include /nix/store in the locate database.

           Type: boolean

           Default: false
```

If you think that is the wrong default, please open a PR.
