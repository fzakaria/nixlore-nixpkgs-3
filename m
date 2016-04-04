From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid conflicts in emacs withpackages
Date: Mon, 04 Apr 2016 12:39:30 +0000
Message-ID: <14429.c205280242@nixpkgs.nixlore.dev>
In-Reply-To: <14429@nixpkgs.nixlore.dev>
References: <14429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14429#issuecomment-205280242
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe a better solution would be to create a path in the store with links to all the dependencies and add that single path to site-start.

I agree this would be ideal, but I think this suffices for now. Thanks!
