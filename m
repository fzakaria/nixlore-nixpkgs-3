From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libuv tests seem to fail randomly on Darwin
Date: Thu, 09 Mar 2017 08:36:28 +0000
Message-ID: <23651.c285288193@nixpkgs.nixlore.dev>
In-Reply-To: <23651@nixpkgs.nixlore.dev>
References: <23651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23651#issuecomment-285288193
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I'm trying to avoid Darwin.)  Most of the dependencies are relatively new, due to cmake using it.  IIRC that dependency is still optional, so one way to mitigate the impact would be to avoid building cmake with libuv on Darwin.

It's a bit strange, because all the libuv tests we run on Linux used to work on Darwin a few months ago, I think.
