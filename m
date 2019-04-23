From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh: 0.8.5 -> 0.8.7
Date: Tue, 23 Apr 2019 05:27:05 +0000
Message-ID: <58307.c485648773@nixpkgs.nixlore.dev>
In-Reply-To: <58307@nixpkgs.nixlore.dev>
References: <58307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58307#issuecomment-485648773
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `.pc` file is wrong as well
```
Cflags: -I/nix/store/mv7grkl7hzmcnv83kagmj73sz298bsv9-libssh-0.8.7/include
```

And that's in the `dev` output.
