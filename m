From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Guix] msbuild outdated mono dependencies?
Date: Mon, 29 May 2023 11:34:23 +0000
Message-ID: <81194.c1567019001@nixpkgs.nixlore.dev>
In-Reply-To: <81194@nixpkgs.nixlore.dev>
References: <81194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81194#issuecomment-1567019001
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this issue should be closed and the discussion moved to some other channel, since this isnt related in any way to `nixpkgs`?

Anyway, in your initial issue, I think you're confusing the different parts of the .NET ecosystem (it's a mess, I know :)).

To build https://github.com/protobuf-net/protobuf-net, you need the `dotnet` CLI, which is part of .NET Core (or .NET, starting with versions 5 and up). In nixpkgs this is packaged [here]().

`msbuild` is part of the Mono project, which was an open-source version of .NET Framework, which predates .NET Core. You can find out more about the .NET ecosystem here:
- https://learn.microsoft.com/en-us/archive/msdn-magazine/2017/september/net-standard-demystifying-net-core-and-net-standard
- https://auth0.com/blog/navigating-dotnet-maze/
