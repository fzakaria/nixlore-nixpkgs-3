From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] privoxy: upstart to systemd conversion, actions file editing
Date: Tue, 22 Jul 2014 23:09:56 +0000
Message-ID: <3344.c49813797@nixpkgs.nixlore.dev>
In-Reply-To: <3344@nixpkgs.nixlore.dev>
References: <3344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3344#issuecomment-49813797
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ehmry looks nice thanks. Perhaps it logs to systemd this way? Should be good. Otherwise, make it fork and tell systemd that the service type is forking, but I think if it logs to the journal that's better.
