From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hide boot messages when plymouth is enabled
Date: Fri, 02 May 2025 17:14:38 +0000
Message-ID: <32556.c2847716607@nixpkgs.nixlore.dev>
In-Reply-To: <32556@nixpkgs.nixlore.dev>
References: <32556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32556#issuecomment-2847716607
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is something that always happens even with the default config (without plymouth: replace "plymouth" above with "boot logs"). But I wonder if there's a way to eliminate this black screen gap.

I'm shooting in the dark here, but there is a feature called smooth transition. I only know of GDM that supports this feature.
