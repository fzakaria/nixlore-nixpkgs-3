From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Drop gnome3.gconf
Date: Thu, 23 Aug 2018 22:13:22 +0000
Message-ID: <43268.c415587836@nixpkgs.nixlore.dev>
In-Reply-To: <43268@nixpkgs.nixlore.dev>
References: <43268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43268#issuecomment-415587836
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would really like this to be a warning instead:

```nix
{
  gconf = throw "gconf has been removed because it's a pile of trash, see #43268";
}
```

I had to look through `git log` to find the commit, then go to the commits github page to find this PR :/
