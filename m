From: "tm-nihonsuki" <tm-nihonsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] appimage-run improvements
Date: Thu, 28 Mar 2019 17:34:16 +0000
Message-ID: <57169.c477697665@nixpkgs.nixlore.dev>
In-Reply-To: <57169@nixpkgs.nixlore.dev>
References: <57169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57169#issuecomment-477697665
X-GitHub-Login: tm-nihonsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgive me if this is the wrong place to mention this.  Just run appimage-run on the latest Synfigstudio and it failed with:
`error while loading shared libraries: libltdl.so.7: cannot open shared object file: No such file or directory`
From what I've read around the problem, appimages assume a core of available library modules that don't need to be included with the app.  Could it be that appimage-run is out of sync with that list?
Thanks for your patience.
