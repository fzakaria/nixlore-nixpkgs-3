From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mopidy is broken
Date: Thu, 07 Dec 2017 15:32:26 +0000
Message-ID: <32234.c350002227@nixpkgs.nixlore.dev>
In-Reply-To: <32234@nixpkgs.nixlore.dev>
References: <32234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32234#issuecomment-350002227
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bisecting lead to 40851a4d26daabf1613c9a79e638aaf9f94b476c. I am currently verifying that by running mopidy on unstable with that commit reverted (it is still building).

Maybe @FRidh could have a look here? I also have the suspicion that #32372 is due to the same commit.
