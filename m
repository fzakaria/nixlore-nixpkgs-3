From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NewtonsoftJson: only build Newtonsoft.Json.csproj
Date: Sun, 09 Sep 2018 18:10:07 +0000
Message-ID: <46425.c419733995@nixpkgs.nixlore.dev>
In-Reply-To: <46425@nixpkgs.nixlore.dev>
References: <46425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46425#issuecomment-419733995
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build openra gdata-sharp dotnetPackages.Paket dotnetPackages.FSharpAutoComplete

I have done local builds for `openra`, `gdata-sharp`, `dotnetPackages.Paket` and `dotnetPackages.FSharpAutoComplete` on 18.09. Of those, only `openra` built, but the failures are *unrelated* to this fix. Let's see what the CI sees. (99% sure this gets merged after it finishes building, then backported)
