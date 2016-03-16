From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesos service script missing \
Date: Wed, 16 Mar 2016 01:34:59 +0000
Message-ID: <13925.c197102210@nixpkgs.nixlore.dev>
In-Reply-To: <13925@nixpkgs.nixlore.dev>
References: <13925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13925#issuecomment-197102210
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that your config has a newline after the zk url. Please don't have any whitespace around it.

If you want to be a little hacky you could add the backslash in your config but I would recommend just removing the whitespace, in particular the newline.
