From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Limited documentation on the dotnet/mono framework
Date: Mon, 04 Mar 2019 10:51:33 +0000
Message-ID: <28294.c469208669@nixpkgs.nixlore.dev>
In-Reply-To: <28294@nixpkgs.nixlore.dev>
References: <28294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28294#issuecomment-469208669
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stumbled on this issue by accident (triage). By now we have in addition to mono a dotnet-sdk package.
I am interested in building and running dotnet-sdk on Linux, which seams to be a different use case then described in the mentioned slides. I have started working on a tool which could help building dotnet-sdk projects with NuGet dependencies. https://github.com/baracoder/dotnet2nix
