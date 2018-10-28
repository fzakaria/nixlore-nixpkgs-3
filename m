From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miniflux: init at 2.0.12
Date: Sun, 28 Oct 2018 10:11:47 +0000
Message-ID: <49320.c433691915@nixpkgs.nixlore.dev>
In-Reply-To: <49320@nixpkgs.nixlore.dev>
References: <49320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49320#issuecomment-433691915
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

nitpick:
```diff
{ stdenv
- , lib
, buildGoPackage
- , go
, fetchFromGitHub
}:
```
