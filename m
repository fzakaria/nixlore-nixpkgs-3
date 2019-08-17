From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs: 4.0 -> 6.5
Date: Sat, 17 Aug 2019 12:52:16 +0000
Message-ID: <66736.rc314946197@nixpkgs.nixlore.dev>
In-Reply-To: <66736.patch.830218cc64f5@nixpkgs.nixlore.dev>
References: <66736@nixpkgs.nixlore.dev> <66736.patch.830218cc64f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66736#discussion_r314946197
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/glusterfs/default.nix b/pkgs/tools/filesystems/glusterfs/default.nix
> @@ -69,17 +69,6 @@ rec {
> [...]
>  
> -  patches = [
> -    # Remove when https://bugzilla.redhat.com/show_bug.cgi?id=1450546 is fixed
> -    ./glusterfs-use-PATH-instead-of-hardcodes.patch
> -    # Remove when https://bugzilla.redhat.com/show_bug.cgi?id=1450593 is fixed
> -    ./glusterfs-python-remove-find_library.patch
> -    # Remove when https://bugzilla.redhat.com/show_bug.cgi?id=1489610 is fixed
> -    ./glusterfs-fix-bug-1489610-glusterfind-var-data-under-prefix.patch

The issue https://bugzilla.redhat.com/show_bug.cgi?id=1489610 is still open.

Was this really fixed?
