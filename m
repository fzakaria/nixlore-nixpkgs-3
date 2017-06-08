From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow setting timezone via timedatectl
Date: Thu, 08 Jun 2017 15:46:36 +0000
Message-ID: <26469.c307144261@nixpkgs.nixlore.dev>
In-Reply-To: <26469@nixpkgs.nixlore.dev>
References: <26469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26469#issuecomment-307144261
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a complicated question what is better; I personally prefer system on UTC, user environment with `TZ` set to the current zone and multiple clocks at the bottom of the screen (time where I am, UTC, and times where the people that I usually chat with are).
