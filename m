From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.50 -> 5.51
Date: Wed, 30 Oct 2019 09:01:45 +0000
Message-ID: <69460.r309043977@nixpkgs.nixlore.dev>
In-Reply-To: <69460@nixpkgs.nixlore.dev>
References: <69460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69460#pullrequestreview-309043977
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've cherry-picked the PR locally to the 19.09 release channel and switched my NixOS install over to it.

Had no problems so far. :)

For consistency I would propose squashing the second commit and adding a short description like

`
Also add new configuration flag options and enable them for the bluezFull package by default.
`

Reviewed-by: Moredread <Moredread@users.noreply.github.com>
