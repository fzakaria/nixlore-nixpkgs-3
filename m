From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkd: disallow useDHCP
Date: Tue, 15 Oct 2019 07:12:02 +0000
Message-ID: <69302.c542072770@nixpkgs.nixlore.dev>
In-Reply-To: <69302@nixpkgs.nixlore.dev>
References: <69302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69302#issuecomment-542072770
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are included. The test never ran with networkd, I simply added the `useNetworkd = networkd` and the failing test probably is a valid issue with our networkd config.
