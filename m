From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: add initial support for arm64
Date: Tue, 28 Apr 2020 22:46:36 +0000
Message-ID: <86037.c620894522@nixpkgs.nixlore.dev>
In-Reply-To: <86037@nixpkgs.nixlore.dev>
References: <86037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86037#issuecomment-620894522
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @Mic92, I'm not familiar with how the build bot works, but here are the relevant attributes, all available for both aarch64 and x86_64 unless otherwise noted:
```
dotnetCorePackages.aspnetcore_2_1   (x86_64 only)
dotnetCorePackages.netcore_2_1
dotnetCorePackages.sdk_2_1
dotnetCorePackages.aspnetcore_3_0
dotnetCorePackages.netcore_3_0
dotnetCorePackages.sdk_3_0
dotnetCorePackages.netcore_3_1
dotnetCorePackages.sdk_3_1
```
