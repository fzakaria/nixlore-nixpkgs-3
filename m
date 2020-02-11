From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/locate: don't create /var/cache
Date: Tue, 11 Feb 2020 11:28:35 +0000
Message-ID: <79022.c584591594@nixpkgs.nixlore.dev>
In-Reply-To: <79022@nixpkgs.nixlore.dev>
References: <79022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79022#issuecomment-584591594
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see what is happening here. The patch actually needs to be backported to 19.09, since this is the channel you are using.
