From: "agaida" <agaida@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt: use qt5's mkDerivation
Date: Tue, 24 Sep 2019 17:05:34 +0000
Message-ID: <65482.c534653841@nixpkgs.nixlore.dev>
In-Reply-To: <65482@nixpkgs.nixlore.dev>
References: <65482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65482#issuecomment-534653841
X-GitHub-Login: agaida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My best guess (unvalidated, at the moment) is that there is a "default" configuration file that ships with LXQT. The changes to the Qt wrappers might have broken the resolution of that file's name. Without the default file, the panel's color is "uninitialized"; IIRC the uninitialized `QColor` is all zeros, i.e. black.

@ttuegel - you are right
