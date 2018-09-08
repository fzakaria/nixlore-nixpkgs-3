From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TOR service directory permissions
Date: Sat, 08 Sep 2018 15:54:07 +0000
Message-ID: <46271.c419653114@nixpkgs.nixlore.dev>
In-Reply-To: <46271@nixpkgs.nixlore.dev>
References: <46271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46271#issuecomment-419653114
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't that simply controlled by the `CookieAuthFileGroupReadable` setting? See https://www.torproject.org/docs/tor-manual.html.en?
