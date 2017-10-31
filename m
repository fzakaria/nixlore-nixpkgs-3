From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages still refer to the old npm2nix generated package set
Date: Tue, 31 Oct 2017 11:44:47 +0000
Message-ID: <31032.c340738091@nixpkgs.nixlore.dev>
In-Reply-To: <31032@nixpkgs.nixlore.dev>
References: <31032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31032#issuecomment-340738091
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj node2nix has an overriding mechanism that can be used to provide openssl as an additional dependency. I can show you how to do it.
