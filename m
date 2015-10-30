From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: add record-playback
Date: Fri, 30 Oct 2015 16:47:52 +0000
Message-ID: <10652.c152583839@nixpkgs.nixlore.dev>
In-Reply-To: <10652@nixpkgs.nixlore.dev>
References: <10652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10652#issuecomment-152583839
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I've got builds that incorporate dozens of (private and public) ruby gems from git repos, and in many cases the gems run `git` commands during build. Some of these change frequently during heavy development cycles. At first glance, it seems more complicated to setup the infrastructure and scripts to create the tarballs, but I'll think about that some more.
