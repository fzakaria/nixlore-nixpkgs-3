From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk_3: init at 3.0.100
Date: Wed, 25 Sep 2019 22:04:04 +0000
Message-ID: <69392.c535240924@nixpkgs.nixlore.dev>
In-Reply-To: <69392@nixpkgs.nixlore.dev>
References: <69392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69392#issuecomment-535240924
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build a few sample projects, the only problem is that it's currently limited in the the number of target frameworks that it supports:
```
./packs/NETStandard.Library.Ref/2.1.0/ref/netstandard2.1/mscorlib.dll
./packs/Microsoft.NETCore.App.Ref/3.0.0/ref/netcoreapp3.0/mscorlib.dll
./sdk/3.0.100/ref/mscorlib.dll
./shared/Microsoft.NETCore.App/3.0.0/mscorlib.dll
```
