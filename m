From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pantheon fix GNOME_SESSION_DEBUG conflict
Date: Mon, 02 Dec 2019 18:05:19 +0000
Message-ID: <74838.c560510934@nixpkgs.nixlore.dev>
In-Reply-To: <74838@nixpkgs.nixlore.dev>
References: <74838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74838#issuecomment-560510934
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that this still does not allow parallel installation of both environments due to the conflict of NIX_GSETTINGS_OVERRIDES_DIR but there is not much we can do about that without #74454 

Right, I did think about morphing it into `NIX_GSETTINGS_OVERRIDES_DIRS` but it seemed like a waste of time when work could be done for #74454.
