From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bring back modulesPath
Date: Fri, 05 Jun 2015 13:22:17 +0000
Message-ID: <8188.c109291536@nixpkgs.nixlore.dev>
In-Reply-To: <8188@nixpkgs.nixlore.dev>
References: <8188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8188#issuecomment-109291536
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Any thoughts on having `eval-config.nix` set `modulePath` using scopedImport? That way `lib/modules.nix` stays NixOS-independent. But not a huge difference IMO.
