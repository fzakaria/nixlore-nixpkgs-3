From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [RFC] Add lifecycle stages to nixpkgs
Date: Tue, 24 Jan 2017 14:59:39 +0000
Message-ID: <22096.c274827832@nixpkgs.nixlore.dev>
In-Reply-To: <22096@nixpkgs.nixlore.dev>
References: <22096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22096#issuecomment-274827832
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I can be on board with not Nix evals printing messages. Wouldn't moving it to default.nix do the same thing? Do you have a different suggestion on how to get the word out? Example: we could make nixos-rebuild itself do this.
