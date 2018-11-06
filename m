From: "patrl" <patrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dwarf-fortress: dfhack fatal error
Date: Tue, 06 Nov 2018 08:51:52 +0000
Message-ID: <49779.c436176031@nixpkgs.nixlore.dev>
In-Reply-To: <49779@nixpkgs.nixlore.dev>
References: <49779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49779#issuecomment-436176031
X-GitHub-Login: patrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas @Lassulus just tested it, and dfhack loads now. Thanks!

There's still the following warning about the ruby library, but I think that was there before too:

```
Cannot initialize ruby plugin: failed to load ruby library
```
