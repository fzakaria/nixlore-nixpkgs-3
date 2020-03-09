From: "lucafavatella" <lucafavatella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] androidenv: update generated expressions
Date: Mon, 09 Mar 2020 20:22:32 +0000
Message-ID: <82118.c596760211@nixpkgs.nixlore.dev>
In-Reply-To: <82118@nixpkgs.nixlore.dev>
References: <82118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82118#issuecomment-596760211
X-GitHub-Login: lucafavatella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * As mentioned in commit "bump emulator version to latest stable - as per Linux", "Each OS has a distinct version..." so on macOS it may be not possible to use an emulator: I am not sure whether emulator version is configurable with the current version of the scripts. Help is welcome.

@fmnxl Your insight may be doubly helpful here. I already included your change re dependencies (thanks!); I also noticed that you [had proposed a change](https://github.com/NixOS/nixpkgs/pull/78623/commits/7bf582265385960f5eca33556586a78d2f33c750) that makes emulator `29.3.6` available on both Linux and macOS. Could you please  consider reviewing this (#82118) PR, and prepare a branch with the enhancements you envisage so we get most androidenv-related enhancements merged.
