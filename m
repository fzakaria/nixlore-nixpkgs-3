From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwyddion: 2.48 -> 2.55 (and add options)
Date: Mon, 23 Mar 2020 08:48:12 +0000
Message-ID: <83114.c602461105@nixpkgs.nixlore.dev>
In-Reply-To: <83114@nixpkgs.nixlore.dev>
References: <83114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83114#issuecomment-602461105
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> works fine if Python 2.7 on the current system has pygtk/etc, but not if python27Packages.gwyddion is installed separately?

That is what `propagatedBuildInputs` are for. Btw, I can `import pygtk` fine, just not "gtk".
