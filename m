From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd user-units can't be easily enabled/disabled per user
Date: Mon, 18 May 2020 08:31:01 +0000
Message-ID: <21460.c630029605@nixpkgs.nixlore.dev>
In-Reply-To: <21460@nixpkgs.nixlore.dev>
References: <21460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21460#issuecomment-630029605
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that current behaviour for 20.03 is that user services enabled for all users.
Previous behaviour was so that user services are disabled, until user makes a link with hand
