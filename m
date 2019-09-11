From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request / Help building: evolution-ews
Date: Wed, 11 Sep 2019 23:30:46 +0000
Message-ID: <67281.c530604504@nixpkgs.nixlore.dev>
In-Reply-To: <67281@nixpkgs.nixlore.dev>
References: <67281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67281#issuecomment-530604504
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that you will probably need to create a non-trivial patch for `evolution-data-server` for it to be able to find it. I can probably take a jab at it after we update GNOME to 3.34.
