From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitor: init at 0.6.1
Date: Mon, 23 Dec 2019 04:16:26 +0000
Message-ID: <75897.c568348247@nixpkgs.nixlore.dev>
In-Reply-To: <75897@nixpkgs.nixlore.dev>
References: <75897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75897#issuecomment-568348247
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there was a little issue with that PR after I merged it https://github.com/NixOS/nixpkgs/commit/776893e4d693ffa9e8dc9e94fb14afcbeab2a7e1 :smile: 
I tested the indicator, it works LGTM.

In the force push here, I added the `updateScript` attribute for https://github.com/NixOS/nixpkgs/tree/master/pkgs/desktops/pantheon/nixpkgs_github_update.
