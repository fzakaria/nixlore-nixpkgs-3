From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting btrfs as the default file system for OpenStack images
Date: Sun, 27 Oct 2019 13:25:56 +0000
Message-ID: <72084.c546694478@nixpkgs.nixlore.dev>
In-Reply-To: <72084@nixpkgs.nixlore.dev>
References: <72084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72084#issuecomment-546694478
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some digging, and it seems this requires auto-growing the btrfs file system at boot-time. I went ahead and added some changes that make this possible. I'll open up a pull request when it passes some tests.
