From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Figure out what to do with our uses of builtins.match before Nix 1.12 is released
Date: Thu, 02 Nov 2017 22:58:48 +0000
Message-ID: <28718.c341582655@nixpkgs.nixlore.dev>
In-Reply-To: <28718@nixpkgs.nixlore.dev>
References: <28718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28718#issuecomment-341582655
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It now uses `std::regex` in C++ which I think has slightly different syntax and behavior from before.
