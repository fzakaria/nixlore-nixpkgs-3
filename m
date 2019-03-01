From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: init
Date: Fri, 01 Mar 2019 19:04:32 +0000
Message-ID: <55936.c468775172@nixpkgs.nixlore.dev>
In-Reply-To: <55936@nixpkgs.nixlore.dev>
References: <55936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55936#issuecomment-468775172
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Systemd already has that condition internally, I don't see a reason to duplicate that logic in the modules.

Wait what condition do you mean? How this PR is now, I think it could potentially start mpd/mopidy after snapserver.
