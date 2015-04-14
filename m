From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: allow choosing gtk2 or gtk3
Date: Tue, 14 Apr 2015 15:24:33 +0000
Message-ID: <7294.c92907359@nixpkgs.nixlore.dev>
In-Reply-To: <7294@nixpkgs.nixlore.dev>
References: <7294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7294#issuecomment-92907359
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Even if we accept an argument `gtk` that can be either version, we have to know whether it's version 2 or 3 so we can pass `configure` the appropriate flag.
