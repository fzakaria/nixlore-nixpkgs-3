From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PowerShell: init at 6.0.2
Date: Thu, 31 May 2018 17:00:32 +0000
Message-ID: <41242.c393601804@nixpkgs.nixlore.dev>
In-Reply-To: <41242@nixpkgs.nixlore.dev>
References: <41242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41242#issuecomment-393601804
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me try to see if I can find a workaround.

On Thu, May 31, 2018, 9:53 AM Jörg Thalheim <notifications@github.com>
wrote:

> There would be two options how to proceed with the powershell:
>
>    1. Use the pre-build version of powershell.
>    2. Figure out how to pre-download nuget packages in a reproducible way
>    (there is some dotnet infrastructure in nixpkgs, but I am not sure what
>    state of that is... we can build stuff like fsharp and dotnetcore)
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/41242#issuecomment-393599500>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAABxBS1ZoqgmbBov4w6yILHa7d7_alEks5t4B_5gaJpZM4UScaJ>
> .
>
