From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Natron: init at 1.2.1
Date: Wed, 11 Nov 2015 14:50:55 +0000
Message-ID: <9846.c155802591@nixpkgs.nixlore.dev>
In-Reply-To: <9846@nixpkgs.nixlore.dev>
References: <9846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9846#issuecomment-155802591
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's what `fetchgit` from github does &ndash; the stuff served changes slightly over time. `fetchzip` and `fetchFromGitHub` were introduced exactly to fight that.
