From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos filesystems: unify special filesystems handling
Date: Fri, 19 Aug 2016 11:36:27 +0000
Message-ID: <17822.c240995864@nixpkgs.nixlore.dev>
In-Reply-To: <17822@nixpkgs.nixlore.dev>
References: <17822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17822#issuecomment-240995864
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to add some option, like `special`, to `fileSystems` instead but decided against it for two reasons:
- Most options in `fileSystems` won't be supported for those mount points ;

## \* This option needs to be `listOf` because order matters here; we don't have anything that can mount them intelligently in the right order like systemd early.

Nikolay. 

Sent from a mobile device, please excuse my brevity.
