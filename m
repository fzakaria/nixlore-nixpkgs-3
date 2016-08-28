From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wxwidgets fails to build on OSX
Date: Sun, 28 Aug 2016 15:07:08 +0000
Message-ID: <16066.c242979733@nixpkgs.nixlore.dev>
In-Reply-To: <16066@nixpkgs.nixlore.dev>
References: <16066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16066#issuecomment-242979733
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess `darwin.Carbon` needs to be added (or `darwin.apple_sdk.frameworks.Carbon`)
