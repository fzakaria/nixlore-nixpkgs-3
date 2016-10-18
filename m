From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant service not started
Date: Tue, 18 Oct 2016 22:48:12 +0000
Message-ID: <19409.c254661729@nixpkgs.nixlore.dev>
In-Reply-To: <19409@nixpkgs.nixlore.dev>
References: <19409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19409#issuecomment-254661729
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh of course the fix is not needed for supplicant.nix since the devices take care of pulling the service in.. Maybe a bit hacky :see_no_evil: But if it works.

Maybe someday someone unifies both modules and removes the hacks :pray:
