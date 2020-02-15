From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Marcus7070/spyder
Date: Sat, 15 Feb 2020 04:49:22 +0000
Message-ID: <80084.c586553710@nixpkgs.nixlore.dev>
In-Reply-To: <80084@nixpkgs.nixlore.dev>
References: <80084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80084#issuecomment-586553710
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried enabling the tests on Jedi, 786 failed, 1904 passed. I'm not sure what's wrong with it, I've tried adding in `numpydoc`, `sphinx` and `coverage` like `tox.ini` indicates but that makes no difference. I read a few of those 786 failure logs and can't see any useful information in there. 

On the plus side, master's version of jedi produces similar numbers of fails and passes, so I guess I haven't made anything worse?
