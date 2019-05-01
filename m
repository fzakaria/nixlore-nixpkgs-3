From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono: 5.16.0.220 -> 5.18.1.0
Date: Wed, 01 May 2019 00:56:50 +0000
Message-ID: <58797.c488166110@nixpkgs.nixlore.dev>
In-Reply-To: <58797@nixpkgs.nixlore.dev>
References: <58797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58797#issuecomment-488166110
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, although at this point we can update to a newer version.

> I am unable to build my .NET 4.7.2 projects using the mono-bundled xbuild because it is too old. We would need to package msbuild, like in #43680.

msbuild is available from the `dotnet-sdk` package under `dotnet build` command.
