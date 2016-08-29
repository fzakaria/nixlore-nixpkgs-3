From: "mbrock" <mbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autossh: systemd service doesn't get ssh agent socket path
Date: Mon, 29 Aug 2016 06:58:49 +0000
Message-ID: <17901.c243046583@nixpkgs.nixlore.dev>
In-Reply-To: <17901@nixpkgs.nixlore.dev>
References: <17901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17901#issuecomment-243046583
X-GitHub-Login: mbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@the-kenny Interesting, do you know of an example of another NixOS service that can run as a user service?

I might have time to look into it. I also have an issue with the autossh service not exiting cleanly so I often have to wait for the systemd kill timeout when powering off, so I could look at that at the same time.
