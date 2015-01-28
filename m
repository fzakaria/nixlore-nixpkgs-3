From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/apache: Replace port option by listen option
Date: Wed, 28 Jan 2015 13:32:13 +0000
Message-ID: <5964.c71834775@nixpkgs.nixlore.dev>
In-Reply-To: <5964@nixpkgs.nixlore.dev>
References: <5964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5964#issuecomment-71834775
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman  https://github.com/NixOS/nixpkgs/pull/5542 shows some comments written by you. I was unable to find the one talking about resource tracking. Give me a hint, please. I understood that you'd prefer mysql.services and that's what the final implementation looks like. I tried listening, but I do fail as well.
Such resource tracking is also the first step to find "malicious" apps which use ports you don't intend to be used. Thus it could provide a lot of value. Eg you could automatically derive the firewall from it and so on.
