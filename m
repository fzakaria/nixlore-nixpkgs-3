From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onedrive: init
Date: Mon, 20 Jan 2020 20:51:52 +0000
Message-ID: <77734.r345527747@nixpkgs.nixlore.dev>
In-Reply-To: <77734@nixpkgs.nixlore.dev>
References: <77734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77734#pullrequestreview-345527747
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Not sure about this module, having the user write a config file to their home directory to configure something is not really in the spirit of NixOS at all (which is about declarative system config, not stateful user services). Perhaps [home-manager](https://github.com/rycee/home-manager) is a better place for such a module, since it's focused on single users, allowing you to control home directory paths too.
