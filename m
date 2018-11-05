From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Prometheus: upgrade configuration module to use the 2.x package
Date: Mon, 05 Nov 2018 19:00:28 +0000
Message-ID: <46069.c435993982@nixpkgs.nixlore.dev>
In-Reply-To: <46069@nixpkgs.nixlore.dev>
References: <46069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46069#issuecomment-435993982
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would keep both modules for the next release (to be able to run them in parallel for one release), but with actually having copied the previous module (with intended code duplication). This will make it easier to just remove prometheus(1) after the next release and not having to disentangle them again by hand.
