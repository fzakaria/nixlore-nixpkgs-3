From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mark long-failing packages broken for 18.09
Date: Thu, 13 Sep 2018 13:52:56 +0000
Message-ID: <46385.c421015090@nixpkgs.nixlore.dev>
In-Reply-To: <46385@nixpkgs.nixlore.dev>
References: <46385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46385#issuecomment-421015090
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should get rid of qt56 altogether...

I agree, now that it is no longer used. We kept it for legacy reasons because it was a long-term support release and some packages could not be upgraded.
