From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] WIP: initial packages for LXQt 0.9.0, a light-weight desktop
Date: Wed, 20 May 2015 14:54:32 +0000
Message-ID: <7890.c103916839@nixpkgs.nixlore.dev>
In-Reply-To: <7890@nixpkgs.nixlore.dev>
References: <7890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7890#issuecomment-103916839
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think:
-  Releases should be more stable (for end users) than git repositories, and
  they won't disappear easily, at least ArchLinux use them. :-)
-  Tarballs requires less download time (compare with 'git clone').

And we use names like `foo-git-2015-05-10` for git packages (see #6539).
