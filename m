From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: command-not-found database may provide useless suggestions
Date: Fri, 16 Jun 2017 21:03:19 +0000
Message-ID: <26661.c309133651@nixpkgs.nixlore.dev>
In-Reply-To: <26661@nixpkgs.nixlore.dev>
References: <26661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26661#issuecomment-309133651
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a bug in the code, which generates the database for `command-not-found`: https://github.com/NixOS/nixpkgs/pull/24962#discussion_r111743170 That's why it is disabled by default now.
