From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] EDIT: nixos/stage-2-init: add systemdFlags option
Date: Fri, 27 Jun 2014 13:13:57 +0000
Message-ID: <3105.c47341609@nixpkgs.nixlore.dev>
In-Reply-To: <3105@nixpkgs.nixlore.dev>
References: <3105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3105#issuecomment-47341609
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok i've change this pull request, instead of hardcoding `--system` i added `boot.systemdFlags`, so user can now set his own flags at boot. I also updated pull request msg.
