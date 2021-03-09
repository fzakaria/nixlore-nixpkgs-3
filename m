From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: seq imported from ELPA while already provided by Emacs
Date: Tue, 09 Mar 2021 14:08:06 +0000
Message-ID: <73346.c793945181@nixpkgs.nixlore.dev>
In-Reply-To: <73346@nixpkgs.nixlore.dev>
References: <73346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73346#issuecomment-793945181
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just discovered we have the same case for `project.el`. Should that perhaps also be under a conditional? I guess if you are on an older version of Emacs you want to use the ELPA version, but if you are on the latest version you want the one bundled with Emacs as the version is more recent.
