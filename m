From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] msbuild: init at 15.8
Date: Tue, 30 Jul 2019 23:16:04 +0000
Message-ID: <50842.c516630996@nixpkgs.nixlore.dev>
In-Reply-To: <50842@nixpkgs.nixlore.dev>
References: <50842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50842#issuecomment-516630996
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@billksun Just BTW, there is MSBuild 16 available in dotnet core. I have it at `/nix/store/klwr9h00b25ws7g7wj2iasnvl3b63xa3-dotnet-sdk-2.2.203/sdk/2.2.203/MSBuild.dll` and the Rider IDE is able to detect it and use it, My only issue regarding C# on NixOS is #55435, and that has a reasonable workaround.
