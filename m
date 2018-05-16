From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Streamline DPI settings
Date: Wed, 16 May 2018 15:48:03 +0000
Message-ID: <25892.c389568386@nixpkgs.nixlore.dev>
In-Reply-To: <25892@nixpkgs.nixlore.dev>
References: <25892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25892#issuecomment-389568386
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar Actually that all sounds find to me. The Wayland approach sounds better to me than the X one, so I wouldn't even want to unify them, and besides no one is asking for that in this PR. In both cases, doing *just* font scaling via fontconfig sounds wong and ugly, so I see no reason to expose it.

If somebody on wayland says the Wayland scaling factor stuff isn't working and the fontconfig stuff is the best they have, I'll take it all back. But until then, this PR sounds like the best thing to do. Big :+1: from me.
