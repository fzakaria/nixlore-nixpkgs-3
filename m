From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "value is null while a string was expected" during `nixos-rebuild`
Date: Sat, 16 Sep 2017 19:09:04 +0000
Message-ID: <29466.c329988732@nixpkgs.nixlore.dev>
In-Reply-To: <29466@nixpkgs.nixlore.dev>
References: <29466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29466#issuecomment-329988732
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By running `nixos-rebuild --no-build-output dry-build` at each change, bisect says the problem was 7904499542814b8a4d04fce8dc7ca8c383c083e7, by @qknight.  This perhaps surprises me a bit given the opacity of the failure, but I do, in fact, have dovecot on the system.
