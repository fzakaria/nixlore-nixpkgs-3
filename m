From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Preview: Emacs enhancements
Date: Fri, 17 Apr 2015 19:34:56 +0000
Message-ID: <7431.c94059061@nixpkgs.nixlore.dev>
In-Reply-To: <7431@nixpkgs.nixlore.dev>
References: <7431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7431#issuecomment-94059061
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh wait - this PR doesn't include any predefined package sets? Sorry, misunderstood that.
> 
> We should definitely ship packages from Marmalade and Melpa-Stable though.

It defines `emacs-packages` for the stable packages (ELPA, Marmalade, stable MELPA) and `emacs-packages-unstable` for the unstable. I can probably live with dropping unstable MELPA, though.
