From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam module: enable pam_keyinit.so by default
Date: Wed, 28 Mar 2018 07:20:56 +0000
Message-ID: <30333.c376787227@nixpkgs.nixlore.dev>
In-Reply-To: <30333@nixpkgs.nixlore.dev>
References: <30333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30333#issuecomment-376787227
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz 
I can confirm that the same problem is occurring. It is having trouble requesting the key, and then can't allocate memory. I tested on a staging-18.03 USB drive.
