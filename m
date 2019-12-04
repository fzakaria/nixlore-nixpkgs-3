From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdris2: use python3 for #74295
Date: Wed, 04 Dec 2019 21:12:24 +0000
Message-ID: <74373.c561840745@nixpkgs.nixlore.dev>
In-Reply-To: <74373@nixpkgs.nixlore.dev>
References: <74373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74373#issuecomment-561840745
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace I tried commit [9ac55c6](https://github.com/NixOS/nixpkgs/commit/9ac55c6a743cdddf8768b04b8b58b75a23abd7f3) and everything works except notifications. I'm running KDE and have no problems with notifications in general.
> 

Strange, I believe @jtojnar and I both tested under Gnome3. So perhaps it's related to this, or something is missing from the wrapper that just happen to be in our global environment (or terminal).
