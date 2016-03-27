From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Workaround Skype segfault
Date: Sun, 27 Mar 2016 12:47:00 +0000
Message-ID: <14245.c202057340@nixpkgs.nixlore.dev>
In-Reply-To: <14245@nixpkgs.nixlore.dev>
References: <14245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14245#issuecomment-202057340
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I should also point out that Skype is called through `callPackage_i686`, so it would get 32-bit version of this package automatically... or wait, it would not.
