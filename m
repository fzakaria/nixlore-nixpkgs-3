From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing service: respect cfg.package
Date: Mon, 30 May 2016 08:14:13 +0000
Message-ID: <15810.c222437786@nixpkgs.nixlore.dev>
In-Reply-To: <15810@nixpkgs.nixlore.dev>
References: <15810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15810#issuecomment-222437786
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm This is actually a bug because there already is a package option that is just ignored for the service.
