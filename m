From: "4levels" <4levels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpfpm: allow configuring PHP package per-pool
Date: Mon, 04 Jun 2018 17:41:03 +0000
Message-ID: <41440.c394438444@nixpkgs.nixlore.dev>
In-Reply-To: <41440@nixpkgs.nixlore.dev>
References: <41440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41440#issuecomment-394438444
X-GitHub-Login: 4levels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @wmertens,

Are you sure? I was forced to adjust my phpFpm configurations due to the new nested config attribute. I failed to use the passed set as the new config if no config attribute exists, hope this still makes sense :wink: pm me if it doesn't
