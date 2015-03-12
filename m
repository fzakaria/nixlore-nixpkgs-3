From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: linux file capabilities
Date: Thu, 12 Mar 2015 14:00:34 +0000
Message-ID: <6768.c78484317@nixpkgs.nixlore.dev>
In-Reply-To: <6768@nixpkgs.nixlore.dev>
References: <6768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6768#issuecomment-78484317
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can still create a wrapper with execve and set the caps to be inherited, no? I just fear problems security-wise of having setuid or caps in the nix store.
