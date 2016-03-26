From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd Capabilities issue
Date: Sat, 26 Mar 2016 16:08:45 +0000
Message-ID: <11184.c201873489@nixpkgs.nixlore.dev>
In-Reply-To: <11184@nixpkgs.nixlore.dev>
References: <11184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11184#issuecomment-201873489
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I re-checked: lsof reports that the daemon indeed is listening on `*:80`. It also indicates that transmission is listening for inet connections on the rpc port as well, which I think is somewhat of a concern ... but that's a different issue entirely.
