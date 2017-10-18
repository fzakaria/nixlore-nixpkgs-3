From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbmuxd service: init
Date: Wed, 18 Oct 2017 20:25:45 +0000
Message-ID: <30518.c337717166@nixpkgs.nixlore.dev>
In-Reply-To: <30518@nixpkgs.nixlore.dev>
References: <30518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30518#issuecomment-337717166
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I refactored the service to use a custom user and group. I tested this extensively with 2 iOS devices and had no problems
