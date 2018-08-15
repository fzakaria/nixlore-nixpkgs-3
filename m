From: "lightdiscord" <lightdiscord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonmail-bridge - impossible to add user without gnome-keyring
Date: Wed, 15 Aug 2018 14:52:00 +0000
Message-ID: <45070.c413222538@nixpkgs.nixlore.dev>
In-Reply-To: <45070@nixpkgs.nixlore.dev>
References: <45070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45070#issuecomment-413222538
X-GitHub-Login: lightdiscord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I forgot to add somewhere in a documentation that the service was required for the package to work properly.

On my side I activated it (the service) and I'll test if adding it as a depencency will works, I'll let you know if it fixes the issue.
