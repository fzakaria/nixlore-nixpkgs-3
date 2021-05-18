From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FSharp is out of date
Date: Tue, 18 May 2021 03:13:25 +0000
Message-ID: <60242.c842792951@nixpkgs.nixlore.dev>
In-Reply-To: <60242@nixpkgs.nixlore.dev>
References: <60242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60242#issuecomment-842792951
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The old fsharp/fsharp repo is deprecated. As I understand it, F# is now shipped as part of the standard dotnet-sdk. Maybe we should remove the fsharp package altogether?

Is there a reason to keep `fsharp`? I can't really think of one. Also the new `dotnet-sdk_5` package ships with F# 5.0!
