From: "kevingriffin" <kevingriffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Needed `/run/nginx` for nginx directory absent in 20.03
Date: Wed, 27 Jan 2021 06:28:34 +0000
Message-ID: <85706.c768065098@nixpkgs.nixlore.dev>
In-Reply-To: <85706@nixpkgs.nixlore.dev>
References: <85706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85706#issuecomment-768065098
X-GitHub-Login: kevingriffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone coming in from search, it's pretty likely that the file permission issue is in /var/log/nginx. It might be worth moving that directory out of the way and restarting the nginx unit.
