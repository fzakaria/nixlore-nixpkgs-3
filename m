From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: run daemon with dedicated user as default
Date: Thu, 31 Mar 2016 20:49:32 +0000
Message-ID: <14346.c204121456@nixpkgs.nixlore.dev>
In-Reply-To: <14346@nixpkgs.nixlore.dev>
References: <14346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14346#issuecomment-204121456
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you can't get it to set the ownership, it's better to just remove that logic. I think this is still an improvement and the ownership thing can be figured out later (you can even open a ticket for it, if you feel up to it).
