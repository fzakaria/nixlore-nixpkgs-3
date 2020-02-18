From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mps-youtube: 0.2.8 -> unstable-2020-01-28
Date: Tue, 18 Feb 2020 00:18:57 +0000
Message-ID: <80269.rc380404583@nixpkgs.nixlore.dev>
In-Reply-To: <80269.patch.cc5ba544dad6@nixpkgs.nixlore.dev>
References: <80269@nixpkgs.nixlore.dev> <80269.patch.cc5ba544dad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80269#discussion_r380404583
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6383,8 +6383,6 @@ in {
>  
>    maildir-deduplicate = callPackage ../development/python-modules/maildir-deduplicate { };

deprecation story
```suggestion

  mps-youtube = throw "mps-youtube has moved to all-packages, and no longer available as a python module."
```

@FRidh does this look right?
