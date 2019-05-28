From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace nscd caching with systemd-resolved
Date: Tue, 28 May 2019 15:25:12 +0000
Message-ID: <51911.c496565210@nixpkgs.nixlore.dev>
In-Reply-To: <51911@nixpkgs.nixlore.dev>
References: <51911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51911#issuecomment-496565210
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would using systemd-resolved for all the host caching also imply that we use it for all DNS queries that leave the host? If so, I do not think it is a viable option. It should still be possible for someone to use a local (recursive) resolver that isn't systemd-resolved
