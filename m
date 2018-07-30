From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: add yarnpkg bin alias output
Date: Mon, 30 Jul 2018 20:49:06 +0000
Message-ID: <44133.c409005279@nixpkgs.nixlore.dev>
In-Reply-To: <44133@nixpkgs.nixlore.dev>
References: <44133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44133#issuecomment-409005279
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I agree, and I tried to make that change earlier in the year (#35063).

Updated to simply symlink.  The wrappers work fine, but I don't see why they'd be necessary.
