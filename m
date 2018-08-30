From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild: init at 15.6
Date: Thu, 30 Aug 2018 13:48:56 +0000
Message-ID: <43680.c417325959@nixpkgs.nixlore.dev>
In-Reply-To: <43680@nixpkgs.nixlore.dev>
References: <43680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43680#issuecomment-417325959
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr (pinging because of Discourse post) This would be nice for 18.09. `buildDotnetPackage` is not updated because that would rebuild all .NET packages, and there may be package breakages from the new build system, but this would still be nice for local development of .NET apps. Many frameworks are beginning to require MSBuild on all platforms.
