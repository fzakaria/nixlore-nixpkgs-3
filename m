From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pycangjie: Update to 1.1
Date: Fri, 07 Mar 2014 12:58:24 +0000
Message-ID: <1847.c37021570@nixpkgs.nixlore.dev>
In-Reply-To: <1847@nixpkgs.nixlore.dev>
References: <1847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1847#issuecomment-37021570
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@linquize still, put it there. Python2 install will fail and once we have intrastructure to specify what python versions are supported, we'll disable it for python2.

Maybe also add a comment it doesn't support python2
