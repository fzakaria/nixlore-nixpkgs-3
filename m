From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Release Notes for 18.03 do not tell how to upgrade
Date: Fri, 11 May 2018 21:40:39 +0000
Message-ID: <40351.c388492750@nixpkgs.nixlore.dev>
In-Reply-To: <40351@nixpkgs.nixlore.dev>
References: <40351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40351#issuecomment-388492750
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could add a link to another [section of the manual](https://nixos.org/nixos/manual/index.html#sec-upgrading).  This didn't occur to me, as focused on the changes since the previous release.  EDIT: well, I had put such links into the [release](https://groups.google.com/forum/#!topic/nix-devel/7bRK8FUcC5s) [announcements](https://nixos.org/news.html) instead.

I don't understand the (perceived) issue about `stateVersion`.  As I see it, the main point are a few more complex cases where upgrading could not be reversed naturally; that would go against some basic nix* advantages, so there's the option to let the format of the "state" lag behind.  Only a handful services use this.
