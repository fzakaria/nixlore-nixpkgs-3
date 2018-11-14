From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Wed, 14 Nov 2018 05:08:14 +0000
Message-ID: <49228.c438539302@nixpkgs.nixlore.dev>
In-Reply-To: <49228@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#issuecomment-438539302
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`system-sendmail` has multiple lines in `meta.description`, I think this is generally frowned upon.

Also, as a side note, I think it would be good if somebody would finally add MDA support to `rss2email`. It is kinda crazy to run the whole of Postfix just to save files to users' maildirs. (I planned to do it 4 years ago...)
