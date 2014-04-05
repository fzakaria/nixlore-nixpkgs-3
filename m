From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages collision with haskellPlatform
Date: Sat, 05 Apr 2014 17:53:11 +0000
Message-ID: <1438.c39645619@nixpkgs.nixlore.dev>
In-Reply-To: <1438@nixpkgs.nixlore.dev>
References: <1438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1438#issuecomment-39645619
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti  Do you have any ideas about a longer-term solution here? `ghcWithPackagesOld` does indeed work fine (as does simply not using the platform, which I'm more and more coming to think is irrelevant).
