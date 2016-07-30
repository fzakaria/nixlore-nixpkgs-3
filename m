From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mopidy service requires configuration option, prints confusing error message when not present
Date: Sat, 30 Jul 2016 17:21:21 +0000
Message-ID: <17381.c236377579@nixpkgs.nixlore.dev>
In-Reply-To: <17381@nixpkgs.nixlore.dev>
References: <17381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17381#issuecomment-236377579
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Looks like that is the case, I was able to successfully run mopidy after adding

```
configuration = "[core]";
```

Does anyone know of a nix function to require an attribute?
