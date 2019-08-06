From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] msbuild: init at 16.3
Date: Tue, 06 Aug 2019 00:31:31 +0000
Message-ID: <66134.c518450011@nixpkgs.nixlore.dev>
In-Reply-To: <66134@nixpkgs.nixlore.dev>
References: <66134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66134#issuecomment-518450011
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I did all I could at this point. I can build and run msbuild on my machine.

Known issues: My checkPhase does not seem to be running, I am skipping tests during build, and I am getting a failure from the ci bot which I don't understand.
