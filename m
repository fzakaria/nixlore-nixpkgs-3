From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Miscellaneous: Don't use mkEnableOption
Date: Wed, 21 Sep 2016 11:09:57 +0000
Message-ID: <18803.c248580591@nixpkgs.nixlore.dev>
In-Reply-To: <18803@nixpkgs.nixlore.dev>
References: <18803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18803#issuecomment-248580591
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, I really don’t like this change. I see no positive effect whatsoever, except for adding four lines of code to stuff that was pretty self-descriptive before. Now I’ll have to look up what argument fields options want instead, and will forget to set the default value half of the time.

Strong :-1:.
