From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazaar: error build
Date: Tue, 31 Jul 2018 13:15:19 +0000
Message-ID: <44260.c409216656@nixpkgs.nixlore.dev>
In-Reply-To: <44260@nixpkgs.nixlore.dev>
References: <44260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44260#issuecomment-409216656
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
    (fetchpatch {
      url = "https://bazaar.launchpad.net/~brz/brz/trunk/revision/6754";
      sha256 = "0mdqa9w1p6cmli6976v4wi0sw9r4p5prkj7lzfd1877wk11c9c73";
      name = "CVE-2017-14176.patch";
    })
```

This URL seems like it should be pointing to a diff, not a revision.
