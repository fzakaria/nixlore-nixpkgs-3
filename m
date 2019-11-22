From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grisbi: preferences are never saved
Date: Fri, 22 Nov 2019 00:54:18 +0000
Message-ID: <73880.c557339273@nixpkgs.nixlore.dev>
In-Reply-To: <73880@nixpkgs.nixlore.dev>
References: <73880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73880#issuecomment-557339273
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to have dconf D-Bus service registered. You can do that using `programs.dconf.enable` NixOS option to `true`.
