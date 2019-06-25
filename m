From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-optimise doesn't run in a container of *any* host
Date: Tue, 25 Jun 2019 04:16:06 +0000
Message-ID: <63578.c505275220@nixpkgs.nixlore.dev>
In-Reply-To: <63578@nixpkgs.nixlore.dev>
References: <63578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63578#issuecomment-505275220
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough - I suggest introducing a ```runInContainer``` option in the ```nix-optimise``` module (defaults to false) and setting the ```ConditionVirtualization``` based on that. A proper description that outlines the reasons for setting this to true would be great.
