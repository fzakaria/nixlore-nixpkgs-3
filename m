From: "tm-nihonsuki" <tm-nihonsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] appimage-run improvements
Date: Sat, 30 Mar 2019 10:54:16 +0000
Message-ID: <57169.c478234600@nixpkgs.nixlore.dev>
In-Reply-To: <57169@nixpkgs.nixlore.dev>
References: <57169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57169#issuecomment-478234600
X-GitHub-Login: tm-nihonsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's very helpful.  I've been able to get Synfigstudio to run with appimage-run after adding libtools and a few more libX libraries.  However, I cannot run the app from the start menu entry created when I first ran appimage-run on this image.  What is the best way to proceed.  Is it safe to simply delete the squashfs created and re-run the appimage-run on the image with the new configuration?
