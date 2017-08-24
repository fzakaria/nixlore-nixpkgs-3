From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Fix pam_kwallet5 integration
Date: Thu, 24 Aug 2017 16:32:46 +0000
Message-ID: <28470.c324688287@nixpkgs.nixlore.dev>
In-Reply-To: <28470@nixpkgs.nixlore.dev>
References: <28470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28470#issuecomment-324688287
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I will have to go through and remove the `bin` outputs from every package using Qt.

@benley I will merge this as-is to fix the problem, but it will be shortly obsolete anyway.
