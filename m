From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Errors with fwupd
Date: Thu, 30 Mar 2017 10:19:15 +0000
Message-ID: <24376.c290367054@nixpkgs.nixlore.dev>
In-Reply-To: <24376@nixpkgs.nixlore.dev>
References: <24376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24376#issuecomment-290367054
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you need to create /var/lib/fwupd. I suppose this should all be in a NixOS service... https://github.com/hughsie/fwupd/issues/94
