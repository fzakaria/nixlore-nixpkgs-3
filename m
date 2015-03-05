From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1: fix hibernation
Date: Thu, 05 Mar 2015 15:40:19 +0000
Message-ID: <6675.c77386203@nixpkgs.nixlore.dev>
In-Reply-To: <6675@nixpkgs.nixlore.dev>
References: <6675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6675#issuecomment-77386203
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we shouldn't support major/minor notation since it's a) user-unfriendly and b) not guaranteed to be the same across reboots.
