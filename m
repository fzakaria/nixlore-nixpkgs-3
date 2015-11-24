From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reverse proxy nixos module for nginx
Date: Tue, 24 Nov 2015 10:45:21 +0000
Message-ID: <9693.c159227017@nixpkgs.nixlore.dev>
In-Reply-To: <9693@nixpkgs.nixlore.dev>
References: <9693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9693#issuecomment-159227017
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is the way to go, as this may be blocking further work on abstracting away the nginx config similar to apache config or puppet (or similar) modules for nginx, by possibly making it necessary to make backward incompatible changes?
