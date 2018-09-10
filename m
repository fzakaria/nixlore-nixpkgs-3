From: "brendan-hall" <brendan-hall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Factorio downloads fail to login
Date: Mon, 10 Sep 2018 11:56:01 +0000
Message-ID: <46267.c419886975@nixpkgs.nixlore.dev>
In-Reply-To: <46267@nixpkgs.nixlore.dev>
References: <46267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46267#issuecomment-419886975
X-GitHub-Login: brendan-hall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd love to take a crack at implementing this. I'm thinking we switch to asking the end user to supply their token rather than their password, and simply point them to where they can find it (and/or provide a quick script alongside the rest of the packaging to get their current token for them)
