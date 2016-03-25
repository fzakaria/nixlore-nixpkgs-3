From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p7zip: 9.38 -> 15.14.1
Date: Fri, 25 Mar 2016 06:52:43 +0000
Message-ID: <14191.c201173038@nixpkgs.nixlore.dev>
In-Reply-To: <14191@nixpkgs.nixlore.dev>
References: <14191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14191#issuecomment-201173038
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the reverse dependencies fails for an unrelated reason and so can be ignored. There are a few that look kind of important, though, unetbootin in particular. Could you build those yourself/comment on whether they are likely to break due to this update?
