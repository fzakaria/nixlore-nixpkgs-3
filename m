From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update and improve Mono
Date: Thu, 13 Apr 2017 16:50:32 +0000
Message-ID: <23295.c293958176@nixpkgs.nixlore.dev>
In-Reply-To: <23295@nixpkgs.nixlore.dev>
References: <23295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23295#issuecomment-293958176
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for a long response -- I've tried to look at it back now and then but I don't have a good idea how can I fix this. I think I understand _what_ needs to be fixed -- we need to use NUnit 2 for Boogie instead of Mono's unit. Still, placing `dotnetPackages.NUnit2` to `buildInputs` does nothing.
