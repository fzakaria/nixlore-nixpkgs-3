From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: don't eval description
Date: Tue, 14 Nov 2017 11:22:32 +0000
Message-ID: <31656.c344228654@nixpkgs.nixlore.dev>
In-Reply-To: <31656@nixpkgs.nixlore.dev>
References: <31656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31656#issuecomment-344228654
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this using the following command:

```
$ sh ./nixos/modules/installer/tools/nixos-option.sh services.postgresql.superUser
```
