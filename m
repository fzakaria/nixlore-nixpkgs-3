From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sks: Add option to configure database settings
Date: Sun, 28 Apr 2019 12:58:53 +0000
Message-ID: <54726.c487376953@nixpkgs.nixlore.dev>
In-Reply-To: <54726@nixpkgs.nixlore.dev>
References: <54726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54726#issuecomment-487376953
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@etu Yes, had to wait for today though because I couldn't test it yesterday in a VM (without an existing DB, i.e. with a clean setup).

It's now backported in https://github.com/NixOS/nixpkgs/commit/47e97795363529dfc081228a2a9d49e0d50c7425 and https://github.com/NixOS/nixpkgs/commit/0943e4adc630017918c6cdac6b6632822d9cf44d (turns out there was a second problem with a clean setup - and I've included the full path in the error message to make it easier to find the file).

It's probably not optimal (the module is a bit hacky in general) but it should work now.
