From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkt: 0.14.0 -> 0.15.0
Date: Tue, 19 Jan 2016 11:11:26 +0000
Message-ID: <12323.c172819962@nixpkgs.nixlore.dev>
In-Reply-To: <12323@nixpkgs.nixlore.dev>
References: <12323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12323#issuecomment-172819962
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin instead of relying on `LD_LIBRARY_PATH` it would be best to compile rkt with systemd.
