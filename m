From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to "determined the impact on package closure size"
Date: Sun, 07 Apr 2019 02:50:15 +0000
Message-ID: <51368.c480554235@nixpkgs.nixlore.dev>
In-Reply-To: <51368@nixpkgs.nixlore.dev>
References: <51368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51368#issuecomment-480554235
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The template should at least mention that one should run it on the nix-store path.
I tried running it on the `result` symlink and that just gave me errors that didn't lead me to the correct conclusions.
