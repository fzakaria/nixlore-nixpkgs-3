From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdcm: Fix on darwin (include ApplicationServices, Cocoa)
Date: Fri, 02 Aug 2019 19:46:08 +0000
Message-ID: <65808.c517823001@nixpkgs.nixlore.dev>
In-Reply-To: <65808@nixpkgs.nixlore.dev>
References: <65808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65808#issuecomment-517823001
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing on macos 10.13 - `Cocoa` is also needed. I find it's usually more productive to just take `darwin` as an argument and do any `apple_sdk.frameworks` digging within the package itself.
