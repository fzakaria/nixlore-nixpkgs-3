From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build Android tools from source (adb, SDK, Android Studio, etc.)
Date: Fri, 17 Apr 2020 16:40:20 +0000
Message-ID: <75603.c615347727@nixpkgs.nixlore.dev>
In-Reply-To: <75603@nixpkgs.nixlore.dev>
References: <75603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75603#issuecomment-615347727
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is currently impossible to accept the android license when the sdk sits in the nix store, and is installed through nixpkgs. So this is probably needed.

https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-615344955
