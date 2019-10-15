From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: raspberry pi doesn't boot without monitor attached
Date: Tue, 15 Oct 2019 18:51:46 +0000
Message-ID: <70230.c542354070@nixpkgs.nixlore.dev>
In-Reply-To: <70230@nixpkgs.nixlore.dev>
References: <70230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70230#issuecomment-542354070
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this on the 3B (not plus), and that the workaround above fixes it. I'll see if I can debug more, is there any upstream report?

For my notes: The earliest nixpkgs version I can confirm this was 30127503a5edd2da66f889e39e2c9b000d11a1bf, and 19.03 was still OK.
