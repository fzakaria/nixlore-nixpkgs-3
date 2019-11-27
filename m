From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.arviz: init at 0.5.1
Date: Wed, 27 Nov 2019 03:33:13 +0000
Message-ID: <73988.c558913183@nixpkgs.nixlore.dev>
In-Reply-To: <73988@nixpkgs.nixlore.dev>
References: <73988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73988#issuecomment-558913183
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Can you give output?  I have a MacOSX machine I can test on.  But the issue might be (and commonly is based on the other tests) other packages in the ecosystem being just plain broken on NixOS.  I can disable that test if we cannot come to a satisfactory method of making it work.

However, it should be noted that when @risicle left that review I had tests disabled.  It was only at the prompting of @jonringer that I added them back in.
