From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutableUsers = false; can lock you out of root
Date: Thu, 28 Jan 2016 15:21:00 +0000
Message-ID: <7308.c176232800@nixpkgs.nixlore.dev>
In-Reply-To: <7308@nixpkgs.nixlore.dev>
References: <7308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7308#issuecomment-176232800
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a SSH authorized key set, but disabled openssh and mutableUsers, so I still locked myself out. Maybe this can be re-opened to fix that particular loophole?
