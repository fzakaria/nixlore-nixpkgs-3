From: "Skythrew" <Skythrew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: policykit is effectively broken for programs outside the global environment
Date: Tue, 08 Apr 2025 20:02:03 +0000
Message-ID: <29048.c2787532678@nixpkgs.nixlore.dev>
In-Reply-To: <29048@nixpkgs.nixlore.dev>
References: <29048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29048#issuecomment-2787532678
X-GitHub-Login: Skythrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that currently, any package which is not installed as a systemPackage can't use Polkit as the policy rules of those packages aren't loaded. This is, I think, another issue.
However, I'm not sure if any other distro is able to do that with Flatpaks/Snaps/AppImages
