From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Difficulties installing kdeApps_latest or kdeApps_stable
Date: Sat, 21 Mar 2015 18:01:45 +0000
Message-ID: <6899.c84411411@nixpkgs.nixlore.dev>
In-Reply-To: <6899@nixpkgs.nixlore.dev>
References: <6899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6899#issuecomment-84411411
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. I can install individual packages, however, I wasn't able to get it to work with `filter`
I get 

```
error: undefined variable ‘filter’ 
```

In the Nix manual I saw that the function can be accessed as builtins.filter . So I tried that instead, but now got a 

```
error: undefined variable ‘isDerivation’
```

I couldn't find anything further about isDerivation in the manual. It doesn't seem to be part of builtins.
