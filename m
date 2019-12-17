From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Tue, 17 Dec 2019 13:44:39 +0000
Message-ID: <56255.c566547096@nixpkgs.nixlore.dev>
In-Reply-To: <56255@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#issuecomment-566547096
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin: Does nginx still have permission to access letsencrypt certificates if we use `services.nginx.virtualHosts.<name>.enableACME`?

 I didn't check yet, just asking.

Also, it seems the ACME test currently is broken on master so I can't easily check it in the test

cc @NinjaTrappeur @arianvp
