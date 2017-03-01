From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcron: 3.1.2 -> 3.2.1
Date: Wed, 01 Mar 2017 02:51:54 +0000
Message-ID: <23320.c283229736@nixpkgs.nixlore.dev>
In-Reply-To: <23320@nixpkgs.nixlore.dev>
References: <23320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23320#issuecomment-283229736
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed:
      "--with-username=root"
      "--with-groupname=root"
Because fcron will no longer build using root as a user
