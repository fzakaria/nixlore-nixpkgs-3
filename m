From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msmtp: Configure sysconfdir to point to /etc
Date: Sat, 19 Jan 2019 13:48:56 +0000
Message-ID: <54316.c455781774@nixpkgs.nixlore.dev>
In-Reply-To: <54316@nixpkgs.nixlore.dev>
References: <54316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54316#issuecomment-455781774
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

msmtp does not ship a default config or something that would be put there if that is what you are asking about, so no, nothing is installed into /etc, the path is just compiled into the binary.
