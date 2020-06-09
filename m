From: "HuwCampbell" <HuwCampbell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 0.16.0 -> 0.17.1
Date: Tue, 09 Jun 2020 01:13:45 +0000
Message-ID: <87638.c640969609@nixpkgs.nixlore.dev>
In-Reply-To: <87638@nixpkgs.nixlore.dev>
References: <87638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87638#issuecomment-640969609
X-GitHub-Login: HuwCampbell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting build failures for arrow-cpp on darwin at the moment. It looks related to this change.

```
CMake Error at cmake_modules/ThirdpartyToolchain.cmake:1860 (get_target_property):
  get_target_property() called with non-existent target "ZSTD::zstd".
```
