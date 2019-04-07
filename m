From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] plasma-5: 5.14.5 -> 5.15.2
Date: Sun, 07 Apr 2019 11:35:59 +0000
Message-ID: <55650.c480582240@nixpkgs.nixlore.dev>
In-Reply-To: <55650@nixpkgs.nixlore.dev>
References: <55650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55650#issuecomment-480582240
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the problem, this line of patch is no longer applied : https://github.com/NixOS/nixpkgs/blob/ba24e89d44302718f22375a1be2485590359669d/pkgs/desktops/plasma-5/plasma-workspace/plasma-workspace.patch#L411

Edit: testing a fix
