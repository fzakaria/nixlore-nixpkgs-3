From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Geary got rebuilt after each system upgrade
Date: Tue, 19 Nov 2019 18:38:24 +0000
Message-ID: <73708.c555647879@nixpkgs.nixlore.dev>
In-Reply-To: <73708@nixpkgs.nixlore.dev>
References: <73708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73708#issuecomment-555647879
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gnidorah Sometimes the tests timeout. I haven't checked yet if a patch we've fetched helped this much, but I assumed it did since it actually succeeded on ofborg. Do you have the revisions you upgraded from?

For example:
```
Geary was built from source from:
`nixos-version` -> `nixos-version`

Geary was cached:
`nixos-version` `nixos-version`
```

I'm also assuming these were all revs that are tested on the channel. Meaning you weren't building your system from git.
