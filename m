From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: home-assistant-custom-components.spook
Date: Sat, 02 Jan 2027 02:43:58 +0000
Message-ID: <609279.c8297078021@nixpkgs.nixlore.dev>
In-Reply-To: <609279@nixpkgs.nixlore.dev>
References: <609279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609279#issuecomment-8297078021
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102024358.i3speEj_GX69eE3grGbrzzBUlFakZpNxn6jFu2ZsBII@z>

I'm confused by that error message because https://github.com/NixOS/nixpkgs/pull/604006 didn't rebuild spook.
@SuperSandro2000 Any idea?
EDIT: Ah, the dependency was added in https://github.com/NixOS/nixpkgs/pull/605311.
