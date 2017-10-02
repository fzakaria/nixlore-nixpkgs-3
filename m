From: "The-M1k3y" <The-M1k3y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gogs: fixed user creation if non-default user
Date: Mon, 02 Oct 2017 14:56:55 +0000
Message-ID: <30020.c333559909@nixpkgs.nixlore.dev>
In-Reply-To: <30020@nixpkgs.nixlore.dev>
References: <30020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30020#issuecomment-333559909
X-GitHub-Login: The-M1k3y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whups, the config I used should of course have `users.users.git = {`
I just minimized the config and missed that dot.
