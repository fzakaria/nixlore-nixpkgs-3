From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Format the config file
Date: Mon, 30 Jan 2017 17:05:07 +0000
Message-ID: <22209.c276121534@nixpkgs.nixlore.dev>
In-Reply-To: <22209@nixpkgs.nixlore.dev>
References: <22209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22209#issuecomment-276121534
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like that should be done in the formatter, not with sed scripts. I like my config files to have *some* blank lines, and think the current output is probably better than removing all of them.

But in reality, I'm unlikely to write any code to fix that. The config file is readable now.
