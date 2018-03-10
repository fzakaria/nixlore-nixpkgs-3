From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsettings-qt: init at 0.1.20170824
Date: Sat, 10 Mar 2018 13:15:45 +0000
Message-ID: <36320.c372029095@nixpkgs.nixlore.dev>
In-Reply-To: <36320@nixpkgs.nixlore.dev>
References: <36320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36320#issuecomment-372029095
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that there is a bug in qtdeclarative: qmlplugindump fails because it can not find or load the Qt platform plugin "minimal".

It is a known issue with Nixpkgs that Qt packages must be installed with `nix-env` or `nixos-rebuild`.
