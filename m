From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add iozone to repository, add self to maintainers.
Date: Fri, 15 Jan 2016 14:01:36 +0000
Message-ID: <12387.c171968281@nixpkgs.nixlore.dev>
In-Reply-To: <12387@nixpkgs.nixlore.dev>
References: <12387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12387#issuecomment-171968281
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Ah, I see. If I understand correctly, the hierarchy under $out should match what would be installed in /usr on an FHS system?

And no, there's no alternative to manual install. The package does provide a lot more architecture support than x86/64 and osx, but I don't have those variants to test on.
