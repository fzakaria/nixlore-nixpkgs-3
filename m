From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightdm: hardcode path to plymouth
Date: Sun, 13 Oct 2019 19:22:11 +0000
Message-ID: <71064.c541449401@nixpkgs.nixlore.dev>
In-Reply-To: <71064@nixpkgs.nixlore.dev>
References: <71064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71064#issuecomment-541449401
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How much does this increase the closure size? Could we just call /run/current-system/.../plymouth, if the module adds it to systemPackages?
