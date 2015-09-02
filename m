From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: init at 5.5.2
Date: Wed, 02 Sep 2015 15:14:34 +0000
Message-ID: <9499.c137121884@nixpkgs.nixlore.dev>
In-Reply-To: <9499@nixpkgs.nixlore.dev>
References: <9499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9499#issuecomment-137121884
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scilab 5 is a major upgrade from Scilab 4, and it uses Java much more heavily, particularly for the GUI.  There are a number of Java dependencies that are missing and I don't have time to add them all to the tree: Flexdock, JOGL, Scirenderer, Jrosetta, Jhall, JLaTeXMath, jgraphx, jeuclid-core, batik >=1.7, xmlgraphics-commons [1].  I agree it would be much better to have a source build though.

[1] http://wiki.scilab.org/Dependencies%20of%20Scilab%205.X
