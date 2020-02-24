From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: seafile-client: fails to launch due to `Could not find the Qt platform plugin "xcb"` in 20.03
Date: Mon, 24 Feb 2020 20:34:33 +0000
Message-ID: <80976.c590535599@nixpkgs.nixlore.dev>
In-Reply-To: <80976@nixpkgs.nixlore.dev>
References: <80976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80976#issuecomment-590535599
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try to see if adding `wrapQtAppsHook` helps?
