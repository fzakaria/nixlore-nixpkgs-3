From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/loolwsd: init - LibreOffice/Collabora Online
Date: Thu, 06 May 2021 08:29:42 +0000
Message-ID: <77383.c833338260@nixpkgs.nixlore.dev>
In-Reply-To: <77383@nixpkgs.nixlore.dev>
References: <77383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383#issuecomment-833338260
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I figured out my issue, its because I had `nix.allowedUsers` set, so the lool user wasn't able to connect to the nix daemon.
> 
> I don't think this is something to worry about since `allowedUsers` is set to "*" by default and some other nixos modules work on this assumption.

Sounds good.

Btw - you have this based on older commit or using this rebased version? If it's on the older one would you upload it somewhere or just paste the nixpkgs commit it is based on so I can possibly bisect between that and the commit this is currently based on?
