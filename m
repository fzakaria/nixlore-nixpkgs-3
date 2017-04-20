From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apitrace: 7.1 -> git
Date: Thu, 20 Apr 2017 11:30:07 +0000
Message-ID: <24829.c295695509@nixpkgs.nixlore.dev>
In-Reply-To: <24829@nixpkgs.nixlore.dev>
References: <24829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24829#issuecomment-295695509
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't consider the nature of this change to imply creating a separate unstable package.  We want `nix-env -u` to update to fix the bugs, and we want to be consistent when/if another release is made.
