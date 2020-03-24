From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor Browser: add-ons disabled on start
Date: Tue, 24 Mar 2020 16:36:52 +0000
Message-ID: <83096.c603353222@nixpkgs.nixlore.dev>
In-Reply-To: <83096@nixpkgs.nixlore.dev>
References: <83096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83096#issuecomment-603353222
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like switching between Tor Browser versions causes it, for instance switching from `mediaSupport = false` to `mediaSupport = true`. After deleting the Tor Browser directory once, the issue is solved until you switch again,
