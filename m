From: "janvorli" <janvorli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix CoreCLR
Date: Mon, 16 Nov 2020 12:56:31 +0000
Message-ID: <25498.c727962262@nixpkgs.nixlore.dev>
In-Reply-To: <25498@nixpkgs.nixlore.dev>
References: <25498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25498#issuecomment-727962262
X-GitHub-Login: janvorli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know, it would be better to ask in the dotnet-source repo. But since the tarball already contains RID of the target platform, I guess it would not help you. And since NiXOS RID is not supported in .NET Core, it seems you'd need to add it first - either as a patch in the source-build (there is a support for automatically applying patches before build) or in the runtime and installer repos. 
But I am no expert on source-build, so it would be preferable to get more details from folks working on the repo itself.
