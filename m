From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpaks can't be run/installed without org.freedesktop.Accounts interface
Date: Sun, 15 Mar 2020 15:30:31 +0000
Message-ID: <81284.c599225275@nixpkgs.nixlore.dev>
In-Reply-To: <81284@nixpkgs.nixlore.dev>
References: <81284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81284#issuecomment-599225275
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that I'm no longer having this same issue with `services.accounts-daemon` enabled, though I'm having the SSL issue mentioned in #82422.
