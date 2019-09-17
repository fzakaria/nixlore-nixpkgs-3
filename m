From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Introduce environment.profileRelativeSessionVariables
Date: Tue, 17 Sep 2019 12:47:58 +0000
Message-ID: <68492.c532205105@nixpkgs.nixlore.dev>
In-Reply-To: <68492@nixpkgs.nixlore.dev>
References: <68492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68492#issuecomment-532205105
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this activate early enough that systemd system services will get it? I'm sure I've had problems before due to them not having XDG_DATA_DIRS set properly.

I did `systemctl --user show-environment` and it has the profile relative environment variables.
