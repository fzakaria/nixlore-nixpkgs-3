From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.apsw: 3.22.0-r1 -> 3.29.0-r1 + sqlite fix
Date: Tue, 22 Oct 2019 21:38:24 +0000
Message-ID: <71711.c545167279@nixpkgs.nixlore.dev>
In-Reply-To: <71711@nixpkgs.nixlore.dev>
References: <71711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71711#issuecomment-545167279
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this package doesn't cause many rebuilds, you could probably rebase it on top of master, and change the base branch

Also staging is a little broken right now due to my bash-completion bump :smile:
