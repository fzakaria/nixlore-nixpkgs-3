From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bintools-wrapper puts target binaries on the build system's path
Date: Tue, 19 May 2020 22:26:47 +0000
Message-ID: <87724.c631116651@nixpkgs.nixlore.dev>
In-Reply-To: <87724@nixpkgs.nixlore.dev>
References: <87724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87724#issuecomment-631116651
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this is embarrassing—I completely misdiagnosed the issue. The `ldconfig` does appear on the GCC builder's path, but GCC seems to take it in stride, and that isn't what actually breaks the build. I'll keep this open, because it probably shouldn't be happening, but it's not a pressing issue.
