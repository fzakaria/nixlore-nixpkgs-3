From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jrnl: 1.9.8 -> 2.4.2
Date: Fri, 15 May 2020 04:57:39 +0000
Message-ID: <87793.c629026569@nixpkgs.nixlore.dev>
In-Reply-To: <87793@nixpkgs.nixlore.dev>
References: <87793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87793#issuecomment-629026569
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails on Darwin. Adding `cryptography` to `propagatedBuildInputs` fixes it.
