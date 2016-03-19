From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lp_solve: mark as broken
Date: Sat, 19 Mar 2016 17:31:18 +0000
Message-ID: <14037.c198753459@nixpkgs.nixlore.dev>
In-Reply-To: <14037@nixpkgs.nixlore.dev>
References: <14037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14037#issuecomment-198753459
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My working hypothesis was that it re-defines some things due to failing to detect that it shouldn't, but I simply could not find the motivation to figure out if that's actually the case.
