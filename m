From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarting socket units
Date: Fri, 22 Oct 2021 08:04:58 +0000
Message-ID: <73853.c949386137@nixpkgs.nixlore.dev>
In-Reply-To: <73853@nixpkgs.nixlore.dev>
References: <73853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73853#issuecomment-949386137
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a lot of bells and whistles, yes. I'm not exactly doing what Domen is suggesting here but rather I'm restarting sockets and stopping associated services, both conditionally on what changed and how the units are configured.
