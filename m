From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All stdenvs should have a generic libc attribute
Date: Thu, 02 Jul 2015 14:12:55 +0000
Message-ID: <6221.c118046710@nixpkgs.nixlore.dev>
In-Reply-To: <6221@nixpkgs.nixlore.dev>
References: <6221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6221#issuecomment-118046710
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gitfoxi I think the point was that we'd require patches to _packages_ (to improve musl/POSIX compatibility) be upstreamed, not patches to _musl_ (to make it bug-compatible with glibc). Although, I don't think we'd want to apply lots of patches to musl either...
