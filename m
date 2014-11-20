From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create a networking.proxy option
Date: Thu, 20 Nov 2014 20:19:51 +0000
Message-ID: <5058.c63872619@nixpkgs.nixlore.dev>
In-Reply-To: <5058@nixpkgs.nixlore.dev>
References: <5058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5058#issuecomment-63872619
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea is good, but I think with an option like that the user expects the proxy to be system-wide and not only for nix. Also I feel networking.envVars is wrong, should mention it's for proxy.
