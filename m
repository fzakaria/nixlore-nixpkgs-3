From: "ForNeVeR" <ForNeVeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix CoreCLR
Date: Thu, 12 Oct 2017 16:49:53 +0000
Message-ID: <25498.c336197206@nixpkgs.nixlore.dev>
In-Reply-To: <25498@nixpkgs.nixlore.dev>
References: <25498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25498#issuecomment-336197206
X-GitHub-Login: ForNeVeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've checked if the coreclr builds; it looks okay. But does anyone have an idea what we'll do next? CoreCLR is only a runtime part of the .NET Core SDK, right? Does that mean we still need to build `dotnet-cli`? Something else?
