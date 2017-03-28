From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross Compiling linux_latest fails with 'crossDrv' missing.
Date: Tue, 28 Mar 2017 19:44:30 +0000
Message-ID: <24388.c289882581@nixpkgs.nixlore.dev>
In-Reply-To: <24388@nixpkgs.nixlore.dev>
References: <24388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24388#issuecomment-289882581
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it started compiling.

There were also some errors in my cryssSystem definition.
I changed my `crossSystem.gcc` to:
```
    gcc = {
      arch = "armv8-a;
      abi = "lp64";
    };
```

Thanks for your help. :+1:
