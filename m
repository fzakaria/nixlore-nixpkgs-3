From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Amazon Images for Aarch64
Date: Fri, 25 Oct 2019 14:11:02 +0000
Message-ID: <62042.c546370351@nixpkgs.nixlore.dev>
In-Reply-To: <62042@nixpkgs.nixlore.dev>
References: <62042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62042#issuecomment-546370351
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m trying to use this image and I am importing it manually (since there seem to be no images on the nixos.org website currently), however the `import-image` task fails with

```
"StatusMessage": "ClientError: EFI partition detected. UEFI booting is not supported in EC2.",
```

🤔
