From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin stable channel on top of release-XX.XX branches
Date: Thu, 04 May 2017 15:01:09 +0000
Message-ID: <25479.c299211766@nixpkgs.nixlore.dev>
In-Reply-To: <25479@nixpkgs.nixlore.dev>
References: <25479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25479#issuecomment-299211766
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we're all on the same page. I'm proposing to use `release-17.03` branch, but have a separate channel for macOS. That means NixOS stable and macOS stable would track same source, but binaries would be updated based on different tests and packages passing/failing.
