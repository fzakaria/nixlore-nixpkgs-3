From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disable verbose logging for XServer, fixes #4333
Date: Thu, 18 Dec 2014 10:46:25 +0000
Message-ID: <5346.c67469453@nixpkgs.nixlore.dev>
In-Reply-To: <5346@nixpkgs.nixlore.dev>
References: <5346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5346#issuecomment-67469453
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra in configuration.nix: `services.xserver.displayManager.xserverArgs = [ "-logverbose" "-verbose" ]`. That should work, no?
