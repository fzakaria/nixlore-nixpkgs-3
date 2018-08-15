From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indicator-application-gtk3: 12.10.0 -> 12.10.1
Date: Wed, 15 Aug 2018 22:57:28 +0000
Message-ID: <45052.c413365267@nixpkgs.nixlore.dev>
In-Reply-To: <45052@nixpkgs.nixlore.dev>
References: <45052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45052#issuecomment-413365267
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that should probably be fixed to `$(out)/lib/indicators3/7/` since this is not a library but more of a plug-in.

Not sure if the indicator library supports loading the indicators from there.
