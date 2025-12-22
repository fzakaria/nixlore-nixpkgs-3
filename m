From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs run via systemd [user] services see substantially different environment
Date: Mon, 22 Dec 2025 21:42:21 +0000
Message-ID: <7329.c3684277596@nixpkgs.nixlore.dev>
In-Reply-To: <7329@nixpkgs.nixlore.dev>
References: <7329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7329#issuecomment-3684277596
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's to one decade of confusing user environment issues

(Friend just ran into this issue when trying to have a systemd service run a normal shell script, but found it didn't have any `PATH` set)
