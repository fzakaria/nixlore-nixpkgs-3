From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix-managed mutable state?
Date: Wed, 09 Dec 2015 06:00:45 +0000
Message-ID: <7420.c163119790@nixpkgs.nixlore.dev>
In-Reply-To: <7420@nixpkgs.nixlore.dev>
References: <7420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7420#issuecomment-163119790
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds similar to what Disnix accomplishes; there's the [separation of concerns](https://github.com/svanderburg/disnix-proxy-example/blob/master/deployment/DistributedDeployment/services-with-proxy.nix), the [automated provisioning of databases](https://github.com/svanderburg/disnix-stafftracker-dotnet-example/blob/master/deployment/DistributedDeployment/services.nix), the dump/restore, and the focus on services. I guess we want a mini-Disnix that only supports deploying to one machine (the local one), integrated with the system activation scripts. cc @svanderburg if that's the case.
