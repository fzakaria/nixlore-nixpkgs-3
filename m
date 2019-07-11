From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.switchboard-plug-pantheon-shell: Fix setting lightdm background
Date: Thu, 11 Jul 2019 01:13:50 +0000
Message-ID: <64273.c510287292@nixpkgs.nixlore.dev>
In-Reply-To: <64273@nixpkgs.nixlore.dev>
References: <64273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64273#issuecomment-510287292
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace sure. can you tell me the steps for testing? should the desktop background for a user also be used in the greeter?

1. open `switchboard` and select a desktop background in the `Desktop` plug.
2. `Log Out` or `Lock` the session. The wallpaper for the greeter should be the same
    as the one you selected for the session.
