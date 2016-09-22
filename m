From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webkitgtk: remove 2.10.x, add 2.14.x
Date: Thu, 22 Sep 2016 20:38:19 +0000
Message-ID: <18850.c249020949@nixpkgs.nixlore.dev>
In-Reply-To: <18850@nixpkgs.nixlore.dev>
References: <18850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18850#issuecomment-249020949
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. The only user of webkitgtk212x is gnome 3.20, which will go away if gnome 3.22 components are able to use the new version.  No need to bother with that.
