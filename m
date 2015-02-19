From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: We have several ruby_2_1_* minor versions for no apparent reason
Date: Thu, 19 Feb 2015 06:12:43 +0000
Message-ID: <6188.c75003901@nixpkgs.nixlore.dev>
In-Reply-To: <6188@nixpkgs.nixlore.dev>
References: <6188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6188#issuecomment-75003901
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm tempted to just delete `ruby_2_1_0`, `ruby_2_1_1`, and `ruby_2_1_2` unless people object. I'm getting sick of applying the same fixes to all of them, and don't see much point in keeping them all around (if I did, I'd just factor out the common behavior).
