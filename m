From: "tyrion" <tyrion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailspring: init at 1.6.3
Date: Tue, 22 Oct 2019 12:18:50 +0000
Message-ID: <69384.c544934542@nixpkgs.nixlore.dev>
In-Reply-To: <69384@nixpkgs.nixlore.dev>
References: <69384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69384#issuecomment-544934542
X-GitHub-Login: tyrion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this pr and it seemed to work fine in the beginning, but then I realized I had problems with my non-google accounts. For some reason SMTP refuses to work. I tried with mailbox.org and posteo.de. The issue I was getting is similar to this one: https://github.com/Foundry376/Mailspring/issues/341

Switching back to my pr ( https://github.com/NixOS/nixpkgs/pull/69027 ) the issue seems to vanish.
