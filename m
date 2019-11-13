From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet.sdk: 2.2.6 -> 3.0.100
Date: Wed, 13 Nov 2019 19:07:58 +0000
Message-ID: <72300.c553553603@nixpkgs.nixlore.dev>
In-Reply-To: <72300@nixpkgs.nixlore.dev>
References: <72300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72300#issuecomment-553553603
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the dotnet executable will check to see if it has a given dotnet runtime, if it doesn't, then it tries to download it into the nix store causing issues when you do a `dotnet restore`
