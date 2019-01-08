From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard - waiting for DNS before trying to start the interface
Date: Tue, 08 Jan 2019 07:50:25 +0000
Message-ID: <30459.c452205175@nixpkgs.nixlore.dev>
In-Reply-To: <30459@nixpkgs.nixlore.dev>
References: <30459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30459#issuecomment-452205175
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My workaround is this:

https://github.com/sjau/nix-expressions/blob/master/wgStartFix.nix
