From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redshift: Install systemd user unit files
Date: Tue, 22 Jan 2019 23:21:17 +0000
Message-ID: <54480.c456603055@nixpkgs.nixlore.dev>
In-Reply-To: <54480@nixpkgs.nixlore.dev>
References: <54480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54480#issuecomment-456603055
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checked and we can't use these service files since we pass extra flags to the `ExecStart` in the unit based on the users specifed configuration. So I don't think we'll care about these in NixOS.

But I guess for other Linux distributions we should still have them installed.
