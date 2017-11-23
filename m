From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix: allow dollar parameters in lists
Date: Thu, 23 Nov 2017 16:18:39 +0000
Message-ID: <30612.c346658234@nixpkgs.nixlore.dev>
In-Reply-To: <30612@nixpkgs.nixlore.dev>
References: <30612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30612#issuecomment-346658234
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 to get this into a bugfix earlier than 18.03, as it currently stands, this just straight-up breaks postfix for most configurations. I'm just a user but wanted to mention that this caused postfix to simply break upon upgrading to 17.09 (note that the service starts normally but parses incorrect destinations, so the failure is hard to catch operationally).
