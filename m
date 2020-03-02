From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: 1.0.3 -> 1.0.5
Date: Mon, 02 Mar 2020 18:40:14 +0000
Message-ID: <81536.c593553197@nixpkgs.nixlore.dev>
In-Reply-To: <81536@nixpkgs.nixlore.dev>
References: <81536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81536#issuecomment-593553197
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

really what was happening was that a single interpreter version was being passed to both, which is also not what we want.
