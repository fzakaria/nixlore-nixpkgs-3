From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jre8: minimize minimal build and add more GUI dependencies to the regular one
Date: Fri, 25 Nov 2016 11:01:45 +0000
Message-ID: <19167.c262932934@nixpkgs.nixlore.dev>
In-Reply-To: <19167@nixpkgs.nixlore.dev>
References: <19167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19167#issuecomment-262932934
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar, I'm on nixpkgs master, and I still can't use -Dswing.defaultlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel  with neither openjdk nor oraclejre, as it doesn't find  GTKLookAndFeel.

How do I diagnose this?
