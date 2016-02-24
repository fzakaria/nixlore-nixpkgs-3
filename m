From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Gazebo multi-robot simulator and dependencies to nixpkgs
Date: Wed, 24 Feb 2016 18:10:11 +0000
Message-ID: <13085.c188386993@nixpkgs.nixlore.dev>
In-Reply-To: <13085@nixpkgs.nixlore.dev>
References: <13085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13085#issuecomment-188386993
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@the-kenny Because I want to package Gazebo for development as well as use, and future versions are being built upon the new release, which has just come out. We need to have a fully functional, ready-to-use version and also keep up with development.

At the time that I made ignition-math-2, it wasn't clear whether I would need any versions earlier than 2.x. The OSRF website is a bit out of date and obscures the current releases of the ignition libraries, so ignition-math-2 doesn't look like the current release at first glance. There's also a 1.x release of Ignition math, and the naming difference is reflected upstream. (Their binary release tarballs are called like ignition-math-12345.tar.gz, and then ignition-math2-45678.tar.gz, etc.)

I also don't yet know whether some other tools I want to package will depend on different versions of the Ignition libraries, since they're intended for general use. Thanks for your comments! I'll keep them in mind and try to keep the number of versions of these packages built for nixpkgs low.

@fpletz I will get those changes done ASAP and ping you again here. Thanks! Every single Nixer I've talked to has been helpful and friendly, which I think has helped the quality of this first attempt immensely. :-)
