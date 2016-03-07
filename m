From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: running kde5 applications without kde as desktop manager
Date: Mon, 07 Mar 2016 18:34:13 +0000
Message-ID: <13715.c193385439@nixpkgs.nixlore.dev>
In-Reply-To: <13715@nixpkgs.nixlore.dev>
References: <13715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13715#issuecomment-193385439
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The missing service error is about some D-Bus service. I will check it out, but it's probably related to NixOS not installing `share/` files into the profile by default. The icon issue is related to Awesome not being XDG-compliant.
