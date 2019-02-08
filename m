From: "jhillyerd" <jhillyerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chezmoi: init at 1.3.0
Date: Fri, 08 Feb 2019 03:50:05 +0000
Message-ID: <55368.c461681701@nixpkgs.nixlore.dev>
In-Reply-To: <55368@nixpkgs.nixlore.dev>
References: <55368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55368#issuecomment-461681701
X-GitHub-Login: jhillyerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good call.  With that change, --version output is now:
```
chezmoi version 1.3.0, commit unknown, built at unknown
```

Guessing we don't want to set the build date to maximize build reproducibility.  Thoughts on commit hash?
