From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envelope: init at 0.0.4
Date: Sat, 12 Oct 2019 22:06:55 +0000
Message-ID: <70763.c541365311@nixpkgs.nixlore.dev>
In-Reply-To: <70763@nixpkgs.nixlore.dev>
References: <70763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70763#issuecomment-541365311
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kjuvi Opened https://github.com/cjfloss/envelope/pull/59 for the issues with appdata validation.
It was set to a strict validation, and it wanted network access which is disallowed in the nix sandbox.
