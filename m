From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea: 1.8.2 -> 1.8.3
Date: Tue, 18 Jun 2019 10:26:46 +0000
Message-ID: <63413.c503045509@nixpkgs.nixlore.dev>
In-Reply-To: <63413@nixpkgs.nixlore.dev>
References: <63413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63413#issuecomment-503045509
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@etu hmm... `cp: cannot create regular file '/var/lib/gitea/custom/conf/app.ini': No such file or directory` definitely seems like it could be a `tmpfiles` issue :thinking:

@GrahamcOfBorg test jackett
