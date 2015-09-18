From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1: fix ZFS root mount
Date: Fri, 18 Sep 2015 21:51:11 +0000
Message-ID: <9905.c141577021@nixpkgs.nixlore.dev>
In-Reply-To: <9905@nixpkgs.nixlore.dev>
References: <9905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9905#issuecomment-141577021
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what's wrong with our current behavior? you shouldn't be using an explicit mount on datasets without legacy mountpoints? I'm not against having an override but it should be explicit.
