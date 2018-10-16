From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python urllib3 build cripples metadata
Date: Tue, 16 Oct 2018 10:54:44 +0000
Message-ID: <46318.c430192911@nixpkgs.nixlore.dev>
In-Reply-To: <46318@nixpkgs.nixlore.dev>
References: <46318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46318#issuecomment-430192911
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know much about python. Is it possible that one of the install methods uses setup.cfg and the other uses setup.py? That would explain why one works and not the other. IT *seems* like setup.cfg has the right data, but setup.py is missing the extra metadata that ipaddress is only needed on 2.x?
