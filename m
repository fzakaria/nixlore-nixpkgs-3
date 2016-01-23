From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Mention autoreconfHook in Package Setup Hooks
Date: Sat, 23 Jan 2016 23:08:38 +0000
Message-ID: <12581.c174230388@nixpkgs.nixlore.dev>
In-Reply-To: <12581@nixpkgs.nixlore.dev>
References: <12581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12581#issuecomment-174230388
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This actually runs autoreconf, libtoolize and automake, essentially preparing the `configure` script in autotools based builds.
