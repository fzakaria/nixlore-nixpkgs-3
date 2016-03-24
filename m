From: "ryanartecona" <ryanartecona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: expected function body after function declarator AVAILABLE_MAC_OS_X_VERSION_10_10_AND_LATER in IOHIDDevice.h
Date: Thu, 24 Mar 2016 19:50:20 +0000
Message-ID: <13779.c200990253@nixpkgs.nixlore.dev>
In-Reply-To: <13779@nixpkgs.nixlore.dev>
References: <13779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13779#issuecomment-200990253
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After starting down the path to fix mplayer on darwin myself, I also hit this.

@copumpkin It's likely I won't be able to help much, but if I wanted to take a stab at doing the Libsystem et al. version bump, where would I start? Can you give a quick lay of the land of darwin stdenv and bootstrap stuff, or point me to where I could read up on it (hoping beyond hope that docs exist for it at all)?
