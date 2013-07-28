From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost 1.53 multithreaded
Date: Sun, 28 Jul 2013 13:03:33 +0000
Message-ID: <784.c21683175@nixpkgs.nixlore.dev>
In-Reply-To: <784@nixpkgs.nixlore.dev>
References: <784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/784#issuecomment-21683175
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Jul 28, 2013 at 05:59:23AM -0700, Stewart Mackenzie wrote:

> > > > Do you mean that boost+cmake doesn't work in nixpkgs? We have dozens
> > > > of
> > > > cmake
> > > > programs finding boost just fine, since many years.
> > 
> > For example, many KDE programs use cmake and boost: pkgs/desktops/kde-4.\* .
> > 
> > This should bring more programs though:
> > $ grep -R 'cmake._boost|boost._cmake' *
> 
> Okay so I'm looking for a cross-platform application (especially with
> windows support) that uses boost+cmake. (I should have been clear earlier,
> the constraints are cross-platform+boost+cmake), sadly nothing came up from
> your grep command except all my mozart-oz stuff.

Here:
applications/audio/yoshimi/default.nix
applications/graphics/freecad/default.nix
applications/graphics/hugin/default.nix
applications/graphics/openimageio/default.nix
applications/misc/bibletime/default.nix
applications/misc/blender/default.nix
applications/networking/p2p/ktorrent/default.nix
applications/office/calligra/default.nix
applications/office/ledger/3.0.nix
applications/office/scribus/default.nix
applications/video/dvswitch/default.nix
desktops/kde-4.8/kdepim-runtime.nix
desktops/kde-4.8/support/akonadi/default.nix
desktops/kde-4.10/kdepim-runtime.nix
desktops/kde-4.10/support/akonadi/default.nix
development/interpreters/hiphopvm/default.nix
development/libraries/CGAL/default.nix
development/libraries/caelum/default.nix
development/libraries/clucene-core/2.x.nix
development/libraries/cppnetlib/default.nix
development/libraries/gstreamer/qt-gstreamer/default.nix
development/libraries/indilib/default.nix
development/libraries/libktorrent/default.nix
development/libraries/mygui/svn.nix
development/libraries/mygui/default.nix
development/libraries/ogrepaged/default.nix
development/libraries/vigra/default.nix
development/libraries/pcl/default.nix
games/blobby/default.nix
games/flightgear/default.nix
games/privateer/default.nix
games/rigsofrods/default.nix
games/spring/default.nix
games/spring/springlobby.nix
games/stuntrally/default.nix
games/widelands/default.nix
tools/filesystems/xtreemfs/default.nix
tools/filesystems/grive/default.nix
