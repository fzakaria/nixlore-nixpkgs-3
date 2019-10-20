From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 3.47.1 -> 4.1.0
Date: Sun, 20 Oct 2019 10:49:43 +0000
Message-ID: <71004.c544241164@nixpkgs.nixlore.dev>
In-Reply-To: <71004@nixpkgs.nixlore.dev>
References: <71004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71004#issuecomment-544241164
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got to do some research about calibre's executables.
Some will throw exceptions, since some environment variables are not set (which was already the case before the update), but if one supplies the correct variables, they seem to work properly.
