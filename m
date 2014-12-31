From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox: Segmentation fault when open a file dialog
Date: Wed, 31 Dec 2014 07:09:32 +0000
Message-ID: <5508.c68427413@nixpkgs.nixlore.dev>
In-Reply-To: <5508@nixpkgs.nixlore.dev>
References: <5508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5508#issuecomment-68427413
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig I think it's hard to reproduce. Today I created a new and fresh user account. Surprisingly VB works fine for this user so I started removing dot file and folders from the affected user.

It turns out that removing .nix-profile fixes the error :-D . Maybe there is some collision with QT in my nix profile ? I have no clue where to look next.
