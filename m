From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package upgrades: Request link to changelog in commit message?
Date: Sat, 17 Nov 2018 12:43:22 +0000
Message-ID: <50483.c439613900@nixpkgs.nixlore.dev>
In-Reply-To: <50483@nixpkgs.nixlore.dev>
References: <50483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50483#issuecomment-439613900
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favor of adding a `changelog` or `releaseNotes` meta entry. E.g. this for postgresql:

```nix
{
  meta.changelog = "https://www.postgresql.org/docs/current/release.html";
}
```

Which will also allow people to more easily link the changelog in the PR.
