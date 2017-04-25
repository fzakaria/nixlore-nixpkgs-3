From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install `displaylink`.
Date: Tue, 25 Apr 2017 19:19:24 +0000
Message-ID: <25169.c297136808@nixpkgs.nixlore.dev>
In-Reply-To: <25169@nixpkgs.nixlore.dev>
References: <25169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25169#issuecomment-297136808
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is compilation error, which can be incompatibilities between application and xorg. Make sure that application version/module version is compatible with xorg. If not probably some patch is needed.
