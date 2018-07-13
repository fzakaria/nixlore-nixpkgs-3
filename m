From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocserv: init at 0.12.1
Date: Fri, 13 Jul 2018 13:42:56 +0000
Message-ID: <42871.c404837330@nixpkgs.nixlore.dev>
In-Reply-To: <42871@nixpkgs.nixlore.dev>
References: <42871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42871#issuecomment-404837330
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I need to define a PAM service for ocserv to actually work with PAM authentication.
security.pam.services.ocserv = {};

good catch! I had this in my VM config and forgot to put it into the actual module :)

> It seems that you've missed a space between --pid-file and /var/run/ocserv.pid in the systemd unit file.

dammit, sorry :/
I guess that I didn't notice as the value was set in my config file as well.
