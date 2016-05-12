From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.Yi is broken
Date: Thu, 12 May 2016 12:10:17 +0000
Message-ID: <14967.c218738411@nixpkgs.nixlore.dev>
In-Reply-To: <14967@nixpkgs.nixlore.dev>
References: <14967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14967#issuecomment-218738411
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just compiled `yi` with https://github.com/NixOS/nixpkgs/commit/2cbb7bf9d1ce519a480880f257cc569fbe4e6269. It worked

```
yi --version
yi 0.12.4
```

So let's merge this commit into master asap, @vcunat.
