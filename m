From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need to prevent a service with startAt from being started on configuration switch
Date: Thu, 19 Jul 2018 16:32:51 +0000
Message-ID: <43821.c406338270@nixpkgs.nixlore.dev>
In-Reply-To: <43821@nixpkgs.nixlore.dev>
References: <43821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43821#issuecomment-406338270
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked through the configuration options for `systemd.services.<name>` and I couldn't find anything else I thought would work.  If there is already an option for such a service to avoid being started except when the timer specifies, I wasn't able to find it.
