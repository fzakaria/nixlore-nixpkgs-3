From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd service: Move mutable configs to /var
Date: Fri, 18 Dec 2015 14:58:23 +0000
Message-ID: <11809.c165797917@nixpkgs.nixlore.dev>
In-Reply-To: <11809@nixpkgs.nixlore.dev>
References: <11809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11809#issuecomment-165797917
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not know of a common approach to solve this :-(

Btw, shouldn't the files be copied to /var/lib/libvirtd/? (Seems they are copied directly to /var/lib/ now.)
