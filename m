From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] msbuild: init at 16.3
Date: Tue, 06 Aug 2019 08:14:45 +0000
Message-ID: <66134.c518561831@nixpkgs.nixlore.dev>
In-Reply-To: <66134@nixpkgs.nixlore.dev>
References: <66134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66134#issuecomment-518561831
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more issue. Jetbrains.rider does not accept the wrapped executable, it only takes the dll. But then the MSBuildExtensionsPath variable is not configured and builds fail. I can fix that in the rider gui by setting msbuild global property, but it is a hassle.
