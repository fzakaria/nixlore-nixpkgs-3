From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] proj: 5.2.0 -> 6.1.1
Date: Mon, 15 Jul 2019 18:28:37 +0000
Message-ID: <64551.c511517052@nixpkgs.nixlore.dev>
In-Reply-To: <64551@nixpkgs.nixlore.dev>
References: <64551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64551#issuecomment-511517052
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl @FRidh I think this is ready for merge for linux. 

the mapnik package (and it's downstream dependencies) for darwin seems to have broken because of this, but the other packages are already broken on master. My initial intuition about the nature of these bugs are listed in the comment above, but it's largely out of my area of comfort.
