From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] removed xchat
Date: Wed, 06 Jan 2016 16:59:53 +0000
Message-ID: <12171.c169388038@nixpkgs.nixlore.dev>
In-Reply-To: <12171@nixpkgs.nixlore.dev>
References: <12171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12171#issuecomment-169388038
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there is no better solution we can agree on, we might as well remove it (meta.broken has a similar effect). I don't care too much about this particular case, I just think removing things from a stable release in general is bad. Normally we should apply patches to stable versions, it just doesn't make a whole lot of sense here because the vulnerability is like 5 years old. In the future we can hopefully patch things in time so we never get into situations like this.
