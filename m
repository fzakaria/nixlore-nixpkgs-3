From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/teamspeak3: Harden ts3 systemd service
Date: Tue, 22 Dec 2026 16:43:52 +0000
Message-ID: <483477.c7959303709@nixpkgs.nixlore.dev>
In-Reply-To: <483477@nixpkgs.nixlore.dev>
References: <483477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483477#issuecomment-7959303709
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally don't host a TS3 server, so I wouldn't know exactly what breaks, but my assumption is something will break. Whether it's noticeable or not is the question. I'm fine with doing the scream test, but also would rather have more people test this change with their actual servers.

Not a ton of users according to Github search. @Mic92 I see you have a TS3 server... do you still use it, and if so, could you smoke test this MR?
