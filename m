From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Unity3D package
Date: Sun, 29 May 2016 15:12:18 +0000
Message-ID: <15793.c222365672@nixpkgs.nixlore.dev>
In-Reply-To: <15793@nixpkgs.nixlore.dev>
References: <15793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15793#issuecomment-222365672
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some testing (thanks @lolwat97) and fixing emerging issues it appears to be ready (at least basic scene, compilation and Asset Store are reported to work). Notice that MonoDevelop is split into a separate `unity3d.monodevelop` output which can be installed ordinarily (via `environmentPackages`, for example). Given that there were several persons interested in #10452 I suggest we move on and merge this. I'll do it in several days unless someone objects.

Current problems with building our own libcef: https://github.com/NixOS/nixpkgs/pull/15648#issuecomment-222320370. When it's resolved we can drop the NixOS service.
