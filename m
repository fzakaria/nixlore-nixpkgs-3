From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system: socket unit restart logic
Date: Tue, 23 Apr 2019 08:29:07 +0000
Message-ID: <33661.c485696730@nixpkgs.nixlore.dev>
In-Reply-To: <33661@nixpkgs.nixlore.dev>
References: <33661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33661#issuecomment-485696730
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's document very carefully how this behaves though. As currently restart logic is very fragile and underspecified in my opinion (see https://github.com/NixOS/nixpkgs/issues/49528)
