From: "AmineChikhaoui" <AmineChikhaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlpack: init at 3.2.1
Date: Sun, 17 Nov 2019 00:37:16 +0000
Message-ID: <73469.c554688638@nixpkgs.nixlore.dev>
In-Reply-To: <73469@nixpkgs.nixlore.dev>
References: <73469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73469#issuecomment-554688638
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please put some empty lines between groups of attributes, like after version.
> That makes it look less bunched up and is common in nixpkgs :)

Done
> How did you generate the hashes? I haven't seen that format(base64?) before in nixpkgs.

It was added a while back in Nix (https://github.com/NixOS/nix/commit/6024dc1d97212130c19d3ff5ce6b1d102837eee6), so when you use a recent version it would suggest those SRI hashes :)
