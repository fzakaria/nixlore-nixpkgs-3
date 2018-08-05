From: "Kaali" <Kaali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Apple SDK: bump to 10.12
Date: Sun, 05 Aug 2018 16:40:14 +0000
Message-ID: <37403.c410532156@nixpkgs.nixlore.dev>
In-Reply-To: <37403@nixpkgs.nixlore.dev>
References: <37403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37403#issuecomment-410532156
X-GitHub-Login: Kaali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ended up getting stuck with the new configd. It tries to include files from macOS SDK. And if I try to depend on apple-sdk.sdk.out I get an infinite recursion error. Any tips on how to debug it?
