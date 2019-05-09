From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ack` installs, but reports "use: command not found"
Date: Thu, 09 May 2019 19:28:27 +0000
Message-ID: <47302.c491034929@nixpkgs.nixlore.dev>
In-Reply-To: <47302@nixpkgs.nixlore.dev>
References: <47302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47302#issuecomment-491034929
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm modifying the shebang to remove the duplicate includes fixes `ack`. I agree it appears to be the line length. Good find, this was puzzling!
