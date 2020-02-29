From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tlp: force necessary settings
Date: Sat, 29 Feb 2020 04:00:05 +0000
Message-ID: <81346.c592854605@nixpkgs.nixlore.dev>
In-Reply-To: <81346@nixpkgs.nixlore.dev>
References: <81346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81346#issuecomment-592854605
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't say ignored, now it will silently override you and _do-the-right-thing:tm:_ 

I agree that it's not ideal that it happens silently. Is there a way to add a warning like "Hey, we're preventing you from being silly, here's my soundcloud"?
