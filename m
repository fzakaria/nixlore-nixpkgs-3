From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does `location.provider` exist?
Date: Thu, 02 Apr 2020 02:22:09 +0000
Message-ID: <84013.c607584022@nixpkgs.nixlore.dev>
In-Reply-To: <84013@nixpkgs.nixlore.dev>
References: <84013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84013#issuecomment-607584022
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the redshift module doesn't consume provider though, only lat/long. from what I saw, it was only there to do `services.geoclue2.enable = true;` see https://github.com/NixOS/nixpkgs/pull/84019
