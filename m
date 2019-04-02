From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Mono to 5.16
Date: Tue, 02 Apr 2019 11:37:20 +0000
Message-ID: <52438.c478957527@nixpkgs.nixlore.dev>
In-Reply-To: <52438@nixpkgs.nixlore.dev>
References: <52438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52438#issuecomment-478957527
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happened in https://github.com/NixOS/nixpkgs/commit/26e8258c41e46bcb22c9bf039d9d3fbd4581d0e4. Now we need to update to 5.18. That version of mono added some useful .NET 4.7.2 compatibility https://github.com/Microsoft/dotnet/blob/master/releases/net472/dotnet472-changes.md#bcl.
