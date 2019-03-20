From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: RuneScape NXT Client (runescape-launcher)
Date: Wed, 20 Mar 2019 16:32:58 +0000
Message-ID: <30582.c474917237@nixpkgs.nixlore.dev>
In-Reply-To: <30582@nixpkgs.nixlore.dev>
References: <30582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30582#issuecomment-474917237
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahhhhhhhhhhhh. I was using https://github.com/NixOS/nixpkgs/issues/30582#issuecomment-339061893 and didn't realize it was completely different from the wrapper/runtime format that was being used before. 

With @fusion809's addition of libglvnd to the wrapper.nix, it seems to launch fine.
The only weird thing is the social network login buttons, which require xdg-open, though I'm not sure what needs to be done beyond that.
