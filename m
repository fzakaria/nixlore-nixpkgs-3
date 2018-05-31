From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PowerShell: init at 6.0.2
Date: Thu, 31 May 2018 16:53:08 +0000
Message-ID: <41242.c393599500@nixpkgs.nixlore.dev>
In-Reply-To: <41242@nixpkgs.nixlore.dev>
References: <41242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41242#issuecomment-393599500
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There would be two options how to proceed:

1. Use the pre-build version of powershell.
2. Figure out how to pre-download nuget packages in a reproducible way (there is some dotnet infrastructure in nixpkgs, but I am not sure what state of that is... we can build stuff like fsharp and dotnetcore)
