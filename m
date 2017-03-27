From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Shrink GCE bootstrap image to minimum size, and auto-expand it to actual size on first boot.
Date: Mon, 27 Mar 2017 15:45:13 +0000
Message-ID: <24360.c289494646@nixpkgs.nixlore.dev>
In-Reply-To: <24360@nixpkgs.nixlore.dev>
References: <24360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24360#issuecomment-289494646
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ljli: Thanks, I missed in my testing that autoResize=true is required. Added to the PR.

(Also I moved to filesystem.'/'.device="/dev/disk/by-label" to match the style of other *-image.nix files)
