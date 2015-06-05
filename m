From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bring back modulesPath
Date: Fri, 05 Jun 2015 13:16:02 +0000
Message-ID: <8188.c109290445@nixpkgs.nixlore.dev>
In-Reply-To: <8188@nixpkgs.nixlore.dev>
References: <8188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8188#issuecomment-109290445
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO our only choices are to do this or to set as a prerequisite (perhaps enforced using `scopedImport`) that `<nixpkgs/nixos/modules>` points there. No strong preference either way.
