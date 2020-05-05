From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: gsettings executed from sway/config fails
Date: Tue, 05 May 2020 15:56:02 +0000
Message-ID: <67704.c624140565@nixpkgs.nixlore.dev>
In-Reply-To: <67704@nixpkgs.nixlore.dev>
References: <67704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67704#issuecomment-624140565
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could not manage to make `wrapGAppsHook` add the missing prefixes to the wrapper. If I add the prefixes manually (like the example from the documentation linked by worldofpeace) it works, but I cannot manage to make `wrapGAppsHook` add them automatically.

If somebody that has more knowledge than me on this subject can help, that would be great :).

EDIT: Found my issue (I was confused by the behavior of `optional` vs `optionals`)
