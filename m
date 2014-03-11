From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/couchdb: fix stopping of service, by making it non-forking, a few other improvments
Date: Tue, 11 Mar 2014 08:35:21 +0000
Message-ID: <1911.c37273071@nixpkgs.nixlore.dev>
In-Reply-To: <1911@nixpkgs.nixlore.dev>
References: <1911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1911#issuecomment-37273071
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the application itself is buggy/misbehaving (changing process after writing its own pidfile) then there's not much you can do :(
Thanks for trying though.
