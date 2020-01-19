From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgres ensurePermissions not working
Date: Sun, 19 Jan 2020 21:56:57 +0000
Message-ID: <77515.c576051768@nixpkgs.nixlore.dev>
In-Reply-To: <77515@nixpkgs.nixlore.dev>
References: <77515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77515#issuecomment-576051768
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Zhen-hao no problem. What is the actual user account name? The user account name has to match between `postgresql` and the linux account.

The post start `systemd` script looks right? Can you paste some commands to show what user exists is `psql` that you use to check?

Are you familiar with `postgresql` socket based authentication? Did you modify any authentication configuration with your `postgresql` instance?

If there is an unsure I would love to get to the bottom of it so don't feel like you are causing me trouble. Definitely not!
