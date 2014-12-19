From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added package attribute to ejabberd.nix module
Date: Fri, 19 Dec 2014 09:39:51 +0000
Message-ID: <5351.c67617012@nixpkgs.nixlore.dev>
In-Reply-To: <5351@nixpkgs.nixlore.dev>
References: <5351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5351#issuecomment-67617012
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh yes :) but did you actually try to use it? It's no-op. In the service you must use that package instead of `pkgs.ejabberd`. It's not that I had to write every single line in the mailing list, I just told you the idea.
