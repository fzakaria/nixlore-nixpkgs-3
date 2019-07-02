From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdk-pixbuf: rename from gdk_pixbuf
Date: Tue, 02 Jul 2019 09:08:39 +0000
Message-ID: <61876.c507590426@nixpkgs.nixlore.dev>
In-Reply-To: <61876@nixpkgs.nixlore.dev>
References: <61876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61876#issuecomment-507590426
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be best to start by making an alias. And keep it like that for one release. That way it will be easier to back-port security fixes.
