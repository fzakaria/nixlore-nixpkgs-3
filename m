From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update and improve Mono
Date: Wed, 26 Apr 2017 13:18:06 +0000
Message-ID: <23295.c297404548@nixpkgs.nixlore.dev>
In-Reply-To: <23295@nixpkgs.nixlore.dev>
References: <23295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23295#issuecomment-297404548
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar 4.6.2 is probably the most widely used version of the runtime as far as I know. So, supporting it would make sense in general for others to use I guess. And yes, it is done as new packages, so nothing depends on it at the moment and it should go pretty painless. Unfortunately I see some of the builds failing (4.6.2 and 5.0), but 4.8 is green.
