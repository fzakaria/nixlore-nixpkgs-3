From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ats-pkg init at 3.2.1.8
Date: Tue, 14 Aug 2018 21:38:14 +0000
Message-ID: <44887.c413024873@nixpkgs.nixlore.dev>
In-Reply-To: <44887@nixpkgs.nixlore.dev>
References: <44887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44887#issuecomment-413024873
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vmchale I just noticed something very peculiar; when I try running the command:

```
 nix-env --show-trace -f /home/brandon/workspace/nixpkgs -iA haskellPackages.ats-pkg  
```

I see the message `installing 'ats-pkg-3.1.0.12'` which is not even remotely the correct version.
