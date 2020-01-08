From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jack Audio does not present any valid output devices
Date: Wed, 08 Jan 2020 06:17:28 +0000
Message-ID: <74742.c571907461@nixpkgs.nixlore.dev>
In-Reply-To: <74742@nixpkgs.nixlore.dev>
References: <74742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74742#issuecomment-571907461
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You shouldn't need the pajackconnect script just to get jack supporting applications to use jack. *once you have jack running* I think they should just work. My problem was that I couldn't get pulse to work in that case without additional work. The reason is that one or the other needs actual control of the audio devs.
