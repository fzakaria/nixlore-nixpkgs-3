From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for reloadable services
Date: Thu, 20 Mar 2014 10:16:19 +0000
Message-ID: <1988.c38151520@nixpkgs.nixlore.dev>
In-Reply-To: <1988@nixpkgs.nixlore.dev>
References: <1988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1988#issuecomment-38151520
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Won't that also reload if the unit itself changes though? If say `ngircd` is upgraded, it's not obvious that a reload is the right thing to do.
