From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Sun, 28 Jul 2019 19:41:03 +0000
Message-ID: <64047.c515789274@nixpkgs.nixlore.dev>
In-Reply-To: <64047@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#issuecomment-515789274
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It annoys me that you had to duplicate the code like that but I don't know what to do about it. :(
Meanwhile I had some trouble figuring out how the heck to run the unit tests. Maybe we should try to document somewhere that if anyone is trying to find something related to the build system they should look in build.py... (I completely forgot about that since the last time I poked at this)
