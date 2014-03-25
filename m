From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: disable patent-encumbered code by default
Date: Tue, 25 Mar 2014 09:52:23 +0000
Message-ID: <2020.c38546445@nixpkgs.nixlore.dev>
In-Reply-To: <2020@nixpkgs.nixlore.dev>
References: <2020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2020#issuecomment-38546445
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most users also want decent font rendering, especially with higher-resolution displays,
Indeed, providing a limited US-only version which does not include any possibly-patented stuff might be the best option so everybody else can keep a functioning system.

It would indeed be nice if we can manage to do this without (US or other) users having to build everything themselves though. Perhaps a different channel can help?
