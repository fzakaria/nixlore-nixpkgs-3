From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linode-api: init at 4.1.1b2
Date: Sun, 23 Jul 2017 13:20:27 +0000
Message-ID: <27544.c317252708@nixpkgs.nixlore.dev>
In-Reply-To: <27544@nixpkgs.nixlore.dev>
References: <27544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27544#issuecomment-317252708
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please disable check out the reason for failing tests: 
https://gist.github.com/Mic92/ebca4d7c604dce042e56cf6e02fab766

If it turns out that tests cannot be run inside a nix build sandbox due network restriction, you can disable them using `doCheck = false;` with a comment, why we cannot run the tests.
