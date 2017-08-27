From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notion missing fonts
Date: Sun, 27 Aug 2017 16:48:06 +0000
Message-ID: <28599.c325210045@nixpkgs.nixlore.dev>
In-Reply-To: <28599@nixpkgs.nixlore.dev>
References: <28599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28599#issuecomment-325210045
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vyp Yeah it is really strange. I just changed the hash in my local branch, ran `nix-env -f . -i notion` and nix downloaded and installed the new version.

Still not sure about the fonts though. I'm not using the module when I install it.
