From: "ajrouvoet" <ajrouvoet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postgis doesn't build: attribute version missing
Date: Mon, 19 Sep 2016 15:15:40 +0000
Message-ID: <18762.c248022852@nixpkgs.nixlore.dev>
In-Reply-To: <18762@nixpkgs.nixlore.dev>
References: <18762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18762#issuecomment-248022852
X-GitHub-Login: ajrouvoet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be related to the declared 'platform', which is 'linux'. This shouldn't be an actual problem though as far as I understand. Because the package can be build on the target of the deployment.
