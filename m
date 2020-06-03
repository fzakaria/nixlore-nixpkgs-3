From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl88x2bu: init at 2020-03-05
Date: Wed, 03 Jun 2020 00:50:49 +0000
Message-ID: <82032.c637890088@nixpkgs.nixlore.dev>
In-Reply-To: <82032@nixpkgs.nixlore.dev>
References: <82032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82032#issuecomment-637890088
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried this PR. rtl88x2bu driver does not build for kernel 5.6.16.

I tried
```
{
    "owner": "cilynx",
    "repo": "rtl88x2bu",
    "rev": "0f159d7cd937a12b818121cb1f1c4910bd1adc72",
    "sha256": "0flqnvzfdb4wsiiqv9vf5gfwd5fgpjvhs9zhqknnv1cmp8msgw6y"
}
```
It works. My wireless nic is now working. Thanks for your contribution.
