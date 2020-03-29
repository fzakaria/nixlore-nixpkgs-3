From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't create iso for offline installation
Date: Sun, 29 Mar 2020 07:02:30 +0000
Message-ID: <7059.c605595328@nixpkgs.nixlore.dev>
In-Reply-To: <7059@nixpkgs.nixlore.dev>
References: <7059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7059#issuecomment-605595328
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still occurs as of Loris (19.09) 
svn = 1927.0fe895ae112
date = 2020-03-29

building an ISO with only a bootloader enabled and no additional packages causes a large (102 for me) number of packages to fail building (if done with --option keep-going true)
