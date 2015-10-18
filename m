From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (not yet tested) gdk-pixbuf: Patch for CVE-2015-7674.
Date: Sun, 18 Oct 2015 07:16:10 +0000
Message-ID: <10443.c148986405@nixpkgs.nixlore.dev>
In-Reply-To: <10443@nixpkgs.nixlore.dev>
References: <10443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10443#issuecomment-148986405
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed to staging. I didn't test apps with it, but maintenance updates of gdk-pixbuf are quite frequent and I don't remember they would ever cause any problems

**For master**: I believe we should also take the whole 2.32.1 version instead of the patches. Well, the only announced difference of master and staging is mass-rebuild status. Perhaps we might do it by merging staging (maybe after waiting for a partial rebuild), but I'm not certain. There are some jobs with cached out-of-disk failures that need restarting.
