From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dockerTools.pullImage` fails to pull image when behind corporate proxy
Date: Tue, 19 Sep 2017 07:36:12 +0000
Message-ID: <29271.c330455636@nixpkgs.nixlore.dev>
In-Reply-To: <29271@nixpkgs.nixlore.dev>
References: <29271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29271#issuecomment-330455636
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kuznero I guess if the commit is in https://github.com/NixOS/nixpkgs-channels/tree/nixos-17.09 , it is then available from the channel.
You can also update the channel and browse `$USER/.nix-defexpr/channels`.

Maybe there is also another way to do this check:)
