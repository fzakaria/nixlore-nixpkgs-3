From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simplify kernel build
Date: Thu, 01 May 2014 15:50:35 +0000
Message-ID: <2296.c41922807@nixpkgs.nixlore.dev>
In-Reply-To: <2296@nixpkgs.nixlore.dev>
References: <2296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2296#issuecomment-41922807
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Is there a build time threshold below which a new kernel for each test (well, some of them can be shared if we're testing stuff that doesn't require special kernel features) would be OK? I can put together some tests to see how long it actually takes (though you'll probably want to run them on the build machines) if so. The issues I had with the systemd upgrade would likely have been caught by the minimal kernel tests.
