From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `screenfetch` installed from nixpkgs gives error message
Date: Mon, 30 Dec 2019 13:22:28 +0000
Message-ID: <76561.c569677269@nixpkgs.nixlore.dev>
In-Reply-To: <76561@nixpkgs.nixlore.dev>
References: <76561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76561#issuecomment-569677269
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those issues seem to be fixed in screenfetch-3.9.1 (I can reproduce the issue on 19.09, but not on master). Will backport the update, that should fix the issue within the next channel update of nixos-19.09 :)
