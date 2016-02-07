From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to specify interface for defaultGateway6
Date: Sun, 07 Feb 2016 15:31:34 +0000
Message-ID: <12500.c181033194@nixpkgs.nixlore.dev>
In-Reply-To: <12500@nixpkgs.nixlore.dev>
References: <12500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12500#issuecomment-181033194
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're using a workaround for something similar:
https://github.com/mayflower/mf-nixops/blob/1187c7ec7d530cd7e0701ea8c64751bbb26495fa/production/raumselektor.nix#L27-L29

I think @fadenb started working on a fix.
