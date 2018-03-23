From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Key repeat rate changed
Date: Fri, 23 Mar 2018 17:57:29 +0000
Message-ID: <22164.c375750973@nixpkgs.nixlore.dev>
In-Reply-To: <22164@nixpkgs.nixlore.dev>
References: <22164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22164#issuecomment-375750973
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I have the autoRepeat options set, I have not encountered this problem. I think we can close this. I might suggest we set defaults for these NixOS options, though, other than `null`, to reduce the future risk that updates change the defaults out from under users.
