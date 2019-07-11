From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ofBorg broken when evaulating xml
Date: Thu, 11 Jul 2019 11:38:11 +0000
Message-ID: <64622.c510449894@nixpkgs.nixlore.dev>
In-Reply-To: <64622@nixpkgs.nixlore.dev>
References: <64622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64622#issuecomment-510449894
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This actually belongs in https://github.com/NixOS/ofborg/ but fine to keep it here for now. I pinged @grahamc already about this. Waiting now.

Interesting if it is really a Nixpkgs commit that caused this. Judging from what I submitted, it would be the `traceVal` that is causing it. That indeed should *not* have gone in. cc  @thomasjm
