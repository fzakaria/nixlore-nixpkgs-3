From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix cudatoolkit building on non-sandboxed systems
Date: Fri, 22 Mar 2019 08:02:33 +0000
Message-ID: <58113.c475527234@nixpkgs.nixlore.dev>
In-Reply-To: <58113@nixpkgs.nixlore.dev>
References: <58113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58113#issuecomment-475527234
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp I added commit 54cc6ad which does as you suggest.  Now the install checks are disabled.  I also added a comment about why it has been disabled.
