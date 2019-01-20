From: "silverhook" <silverhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma-browser-integration does not work with Firefox
Date: Sun, 20 Jan 2019 00:46:26 +0000
Message-ID: <51020.c455827682@nixpkgs.nixlore.dev>
In-Reply-To: <51020@nixpkgs.nixlore.dev>
References: <51020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51020#issuecomment-455827682
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK the `xdg-desktop-portal-kde` is needed for open/save file dialogue. I don’t know if it’s already pulled in as a dependency or not. See https://github.com/NixOS/nixpkgs/issues/53454

Changing from `firefox-bin` to `firefox` seems to enable the basic integration, yes. Thanks :)
