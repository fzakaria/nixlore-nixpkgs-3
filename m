From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libuv tests seem to fail randomly on Darwin
Date: Thu, 09 Mar 2017 09:38:07 +0000
Message-ID: <23651.c285302310@nixpkgs.nixlore.dev>
In-Reply-To: <23651@nixpkgs.nixlore.dev>
References: <23651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23651#issuecomment-285302310
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin stdenv depends on cmake, not sure if that would help.
