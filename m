From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: use parallel pbzip2 implementation
Date: Fri, 24 Apr 2020 16:32:27 +0000
Message-ID: <85941.c619117168@nixpkgs.nixlore.dev>
In-Reply-To: <85941@nixpkgs.nixlore.dev>
References: <85941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85941#issuecomment-619117168
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC the last time I tried to do this there was some discussion on whether or not the output format, in this case the compression algo, of a drv constituted a "public interface" or not; in which case changing it can't be done without further consideration as it breaks things.

IMO: The benefits are significant enough to be worth it, but it needs to be added to the release notes.
