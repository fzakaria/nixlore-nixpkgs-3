From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dnsmasq service does not check errors in custom configuration (extraConfig)
Date: Wed, 07 Oct 2020 03:46:04 +0000
Message-ID: <41225.c704673667@nixpkgs.nixlore.dev>
In-Reply-To: <41225@nixpkgs.nixlore.dev>
References: <41225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41225#issuecomment-704673667
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally this would check the config at rebuild time, like nginx does
