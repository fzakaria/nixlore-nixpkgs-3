From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install nix on Darwin
Date: Thu, 24 Sep 2015 20:16:34 +0000
Message-ID: <9215.c143038733@nixpkgs.nixlore.dev>
In-Reply-To: <9215@nixpkgs.nixlore.dev>
References: <9215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9215#issuecomment-143038733
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ariscn I see those messages every now and then, mostly when pulling packages from hydra (the build server), but I've never seen one turn fatal.

Can you post a full log, including when/how `nix-env` finally fails?

EDIT: this is on OSX 10.10.5
