From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix mattermost systemd unit
Date: Fri, 17 Feb 2017 16:43:30 +0000
Message-ID: <22899.c280701546@nixpkgs.nixlore.dev>
In-Reply-To: <22899@nixpkgs.nixlore.dev>
References: <22899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22899#issuecomment-280701546
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is not possible.  `-h`  needs  a password to authenticate instead of the current user id that runs the command.  `JoinsNamespaceOf` seems like a better solution. let me try this.
