From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible to exclude some package from environment.systemPackages?
Date: Mon, 03 Mar 2025 22:19:46 +0000
Message-ID: <32405.c2695697013@nixpkgs.nixlore.dev>
In-Reply-To: <32405@nixpkgs.nixlore.dev>
References: <32405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32405#issuecomment-2695697013
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant I kindly disagree, but thank you for voicing your opinion. The [last activity in this issue before my comment](https://github.com/NixOS/nixpkgs/issues/32405#issuecomment-1765043274) was 1.5 years ago. The linked PR is over a year old, so is [the last comment from the PR author](https://github.com/NixOS/nixpkgs/pull/255086#issuecomment-1910029128) (though I just saw that there is a recent commit on the branch from that PR by the author 🥳 ). I think, especially for issues which are 7+ years yet unresolved, having one burst of comments per year is acceptable.

To add on the point of the PR: I'm not necessarily convinced that the approach taken in the PR is the ideal one, simply because its rather invasive and thus takes more time to settle. I would much prefer having any solution available right now than to tinker another year with a potentially perfect solution.

Lastly,

> forking nixpkgs isn't that bad, honestly, you'd have to do so to contribute anyway.

I well aware that pressing the fork button is easy. However, for continued use one then also has to maintain that fork, and override the numerous places wherever the change is needed. From the maintenance burden having a sensible change upstream in NixOS/nixpkgs is far preferable compared to maintaining a nixpkgs fork. Your argument is kind of moot, because forking + creating one commit to address the issue +  then having that commit merged upstream is an infinitesimal effort compared to actually carrying an out of stream nixpkgs patch through, while tracking upstream while simultaneously splicing in nixpkgs wherever needed. But yes, maintaining a fork of nixpkgs is not rocket-science, its just also not neglect-able effort.
