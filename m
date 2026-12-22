From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages.dotnet_{10..11}.vmr: use system libraries
Date: Tue, 22 Dec 2026 01:37:50 +0000
Message-ID: <603906.c7933260320@nixpkgs.nixlore.dev>
In-Reply-To: <603906@nixpkgs.nixlore.dev>
References: <603906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603906#issuecomment-7933260320
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222013750.WIY3BdaEql_BZ-oB4PwIBkMc_oyss3spImGxkJXefZM@z>

> If you're cherry-picking [libunwind/libunwind#993](https://github.com/libunwind/libunwind/pull/993), I'd include [libunwind/libunwind#1120](https://github.com/libunwind/libunwind/pull/1120) as well. It fixes [a file descriptor leak](https://github.com/libunwind/libunwind/issues/1119) introduced by the first patch.

The patches didn't apply cleanly, so I tried 1.10.0-rc2, and it hasn't crashed so far.
