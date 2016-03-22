From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network-manager: uses hardcoded path to ping
Date: Tue, 22 Mar 2016 20:35:55 +0000
Message-ID: <14103.c200010068@nixpkgs.nixlore.dev>
In-Reply-To: <14103@nixpkgs.nixlore.dev>
References: <14103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14103#issuecomment-200010068
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg To apply it to the system profile, do the following (assuming that you have made your changes on top of `nixos-unstable` or your other channel of choice to minimize rebuilds): `nixos-rebuild switch -I nixpkgs=path/to/your/nixpkgs`
