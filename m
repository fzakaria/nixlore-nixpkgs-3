From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tahoelafs: 1.10.0 -> 1.10.2
Date: Mon, 28 Dec 2015 21:00:45 +0000
Message-ID: <12004.c167655635@nixpkgs.nixlore.dev>
In-Reply-To: <12004@nixpkgs.nixlore.dev>
References: <12004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12004#issuecomment-167655635
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like #1785 is the reason Twisted was downgraded from this version, I know at least a newer version of carbon actually likes 13.2.0, and graphite and whisper don't depend on twisted. So perhaps bump carbon up?
