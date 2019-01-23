From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.5.2 -> 0.5.3
Date: Wed, 23 Jan 2019 12:57:07 +0000
Message-ID: <54497.c456791716@nixpkgs.nixlore.dev>
In-Reply-To: <54497@nixpkgs.nixlore.dev>
References: <54497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54497#issuecomment-456791716
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which hash specifically?

```
❯ nix-prefetch-github ethereum solidity --rev v0.5.3
{
    "owner": "ethereum",
    "repo": "solidity",
    "rev": "v0.5.3",
    "sha256": "1jq41pd3nj534cricy1nq6wgk4wlwg239387n785aswpwd705jbb"
}
```

Not sure why it's trying to build `slither-analyzer` either. Maybe cause I'm the maintainer?
