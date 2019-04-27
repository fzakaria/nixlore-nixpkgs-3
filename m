From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorri: reserve attribute name
Date: Sat, 27 Apr 2019 09:38:41 +0000
Message-ID: <60268.c487271328@nixpkgs.nixlore.dev>
In-Reply-To: <60268@nixpkgs.nixlore.dev>
References: <60268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60268#issuecomment-487271328
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we’re in a special situation here, because it’s specifically a nix tool that people would expect for nix, but we don’t want to make any commitments to stability right now, nor any releases.
When we give it an error message, the user experience is much better.
