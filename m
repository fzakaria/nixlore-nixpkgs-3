From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrapper doesn't process @option files
Date: Wed, 19 Oct 2016 12:33:33 +0000
Message-ID: <19680.c254798810@nixpkgs.nixlore.dev>
In-Reply-To: <19680@nixpkgs.nixlore.dev>
References: <19680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19680#issuecomment-254798810
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, they're getting pretty big. It seems like the main job of the wrapper is to override default behavior that is not nix-friendly? Perhaps it's time to start looking at integrating our overrides into the underlying compiler codebases so we don't have to rederive a lot of their option parsing?
