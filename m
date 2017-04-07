From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: fix dispatcher scripts
Date: Fri, 07 Apr 2017 11:23:47 +0000
Message-ID: <24507.c292512150@nixpkgs.nixlore.dev>
In-Reply-To: <24507@nixpkgs.nixlore.dev>
References: <24507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24507#issuecomment-292512150
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I wonder what the original intent was here. The latter part seems to suggest that users were supposed to be able to declare the script text directly but that obviously clashes with the use of source.

This change makes sense to me, anyway, so if nobody objects I'll integrate it soon.
