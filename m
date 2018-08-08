From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Non-idempotent behaviour when overriding a package
Date: Wed, 08 Aug 2018 19:29:48 +0000
Message-ID: <44309.c411524402@nixpkgs.nixlore.dev>
In-Reply-To: <44309@nixpkgs.nixlore.dev>
References: <44309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44309#issuecomment-411524402
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought that was non-ambiguous, but let's try again:

```
 nixpkgs.config = {
    packageOverrides = self: {
        teamviewer = nixpkgs_master.teamviewer;
    };
};
```
