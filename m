From: "moyamo" <moyamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: too many subdirs included in load-path
Date: Fri, 15 Mar 2019 07:19:24 +0000
Message-ID: <57622.c473183626@nixpkgs.nixlore.dev>
In-Reply-To: <57622@nixpkgs.nixlore.dev>
References: <57622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57622#issuecomment-473183626
X-GitHub-Login: moyamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally if I remove `subdirs.el` then the packages specified in `emacsWithPackages` are not loaded at all. So it seems like the easiest solution would be to add a .nosearch to the relevant directories in `realgud` either upstream or here.
