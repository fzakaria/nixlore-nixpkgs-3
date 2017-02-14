From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: python: pandas 0.17.1 broken on darwin (sandbox)
Date: Tue, 14 Feb 2017 10:08:26 +0000
Message-ID: <11623.c279663920@nixpkgs.nixlore.dev>
In-Reply-To: <11623@nixpkgs.nixlore.dev>
References: <11623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11623#issuecomment-279663920
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test states:

```
  if sys.platform == 'win32':
            pytest.skip(
                "skipping on win platforms as locale not available")
```

Perhaps we can just skip this test in nixpkgs too?
