From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swap: extend randomEncryption to plainOpen and ability to select cipher
Date: Mon, 22 May 2017 23:13:07 +0000
Message-ID: <25999.c303244877@nixpkgs.nixlore.dev>
In-Reply-To: <25999@nixpkgs.nixlore.dev>
References: <25999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25999#issuecomment-303244877
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I did the tests and intended to merge #24900 but postoned it to later today, it was a good decision ~_^

Let's try to use `coerceTo` and if it doesn't work the second option would be to rename this subtree to say just `encryption` and add an entry to `rename.nix`. I like the new option!
