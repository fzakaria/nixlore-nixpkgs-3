From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross jobs failing on Hydra
Date: Fri, 13 Jul 2018 23:18:54 +0000
Message-ID: <42407.c404977129@nixpkgs.nixlore.dev>
In-Reply-To: <42407@nixpkgs.nixlore.dev>
References: <42407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42407#issuecomment-404977129
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that those are some ancient version 5 (current coreutils is 8) packages. I haven’t tried them, but cross compiling coreutils with mingw right now results in:

```
configure: error: could not determine how to read list of mounted file systems
```

See also https://stackoverflow.com/a/8355683
