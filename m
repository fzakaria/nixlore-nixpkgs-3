From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "haskellPackages.extend" and "haskellPackages.override" are incompatible
Date: Tue, 17 Jul 2018 12:44:06 +0000
Message-ID: <26561.c405568648@nixpkgs.nixlore.dev>
In-Reply-To: <26561@nixpkgs.nixlore.dev>
References: <26561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26561#issuecomment-405568648
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `haskellPackages.override (old: {`

@ElvishJerricco Still confused by this. It gets me

```
error: value is a function while a set was expected
```

And indeed so far all uses of `override` I've seen look like `haskellPackages.override { ... }`.

Am I missing something?
