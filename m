From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant does not work with multiple interfaces
Date: Sat, 18 May 2019 19:52:24 +0000
Message-ID: <61391.c493702805@nixpkgs.nixlore.dev>
In-Reply-To: <61391@nixpkgs.nixlore.dev>
References: <61391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61391#issuecomment-493702805
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this. wpa_supplicant needs a separate config file for each interface. I think the module should be restructured so that networks are per interface. I need this to work, so I'm going to hack something together, and then make a PR where we can figure out backward compatibility.
