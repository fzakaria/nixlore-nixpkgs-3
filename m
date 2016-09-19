From: "ajrouvoet" <ajrouvoet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postgis doesn't build: attribute version missing
Date: Mon, 19 Sep 2016 16:12:07 +0000
Message-ID: <18762.c248038902@nixpkgs.nixlore.dev>
In-Reply-To: <18762@nixpkgs.nixlore.dev>
References: <18762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18762#issuecomment-248038902
X-GitHub-Login: ajrouvoet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed. I can try and get rid of composableDerivation in this particular instance (postgis) and I'll submit a PR for that.
