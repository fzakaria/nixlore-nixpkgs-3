From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql service: change default data directory for 17.09
Date: Mon, 29 May 2017 20:53:01 +0000
Message-ID: <25931.c304729002@nixpkgs.nixlore.dev>
In-Reply-To: <25931@nixpkgs.nixlore.dev>
References: <25931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25931#issuecomment-304729002
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I agree that having the databases in different locations is no ideal. However I think there is no strong reason to have a `/var/db` instead of having the database in `/var/lib`. Especially if it makes the mysql tooling work out of the box.
