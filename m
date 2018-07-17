From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create config builder to handle default config values
Date: Tue, 17 Jul 2018 15:30:34 +0000
Message-ID: <43672.c405624753@nixpkgs.nixlore.dev>
In-Reply-To: <43672@nixpkgs.nixlore.dev>
References: <43672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43672#issuecomment-405624753
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conceptually I like this a lot.

1) I think I'd prefer envVar not be added to mkOption, to make it harder to use in NixOS. what do you and others think?
2) will this break if I add arbitrary other stuff to my configuration?
