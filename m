From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autossh: systemd service doesn't get ssh agent socket path
Date: Thu, 25 Aug 2016 23:43:44 +0000
Message-ID: <17901.c242580610@nixpkgs.nixlore.dev>
In-Reply-To: <17901@nixpkgs.nixlore.dev>
References: <17901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17901#issuecomment-242580610
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe a solution would be to make autossh an user service instead of a system one? Then we can `--import` the environment var after login.
