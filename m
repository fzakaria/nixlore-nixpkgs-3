From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.gruvbox-community: init at 2019-05-31
Date: Fri, 31 May 2019 09:36:17 +0000
Message-ID: <62259.c497645600@nixpkgs.nixlore.dev>
In-Reply-To: <62259@nixpkgs.nixlore.dev>
References: <62259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62259#issuecomment-497645600
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaking changes are not the only consideration, there is also trust. People may have vetted gruvbox and put their trust in its author. Silently changing who is in control of the gruvbox package may be problematic, especially if its a relatively recent fork (not big community support / review yet) and its not entirely clear who is behind it.

I'm not sure if it is easily possible with the current non-namespaced vim plugin infrastructure, but I'd prefer this to be added as a separate plugin (`gruvbox-community` or something).
