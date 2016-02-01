From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev service: generate hwdb database from all udev packages
Date: Mon, 01 Feb 2016 17:03:54 +0000
Message-ID: <12724.c178070083@nixpkgs.nixlore.dev>
In-Reply-To: <12724@nixpkgs.nixlore.dev>
References: <12724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12724#issuecomment-178070083
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a patch to drop our hwdb location changes -- I haven't known about them, and without removing them the patchset is not fully correct. Notice that this makes it a mass rebuild!
