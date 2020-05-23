From: "majewsky" <majewsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl reload causes Prosody to read wrong configuration file
Date: Sat, 23 May 2020 18:19:34 +0000
Message-ID: <72367.c633110458@nixpkgs.nixlore.dev>
In-Reply-To: <72367@nixpkgs.nixlore.dev>
References: <72367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72367#issuecomment-633110458
X-GitHub-Login: majewsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I can reproduce on the 20.03 channel, with identical log output. Last `nixos-rebuild switch --update` succeeded this morning.
