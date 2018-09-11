From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dart: 1.24.3 -> 2.0.0
Date: Tue, 11 Sep 2018 15:39:32 +0000
Message-ID: <46526.c420318932@nixpkgs.nixlore.dev>
In-Reply-To: <46526@nixpkgs.nixlore.dev>
References: <46526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46526#issuecomment-420318932
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`all-packages.nix` has a few references to dart version:

```nix
  dart = callPackage ../development/interpreters/dart { };
  dart_stable = dart.override { version = "1.24.3"; };
  dart_old = dart.override { version = "1.16.1"; };
  dart_dev = dart.override { version = "2.0.0-dev.26.0"; };
```

Could you please update them according the version change?
