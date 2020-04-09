From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system: socket unit restart logic
Date: Thu, 09 Apr 2020 13:14:57 +0000
Message-ID: <33661.c611521418@nixpkgs.nixlore.dev>
In-Reply-To: <33661@nixpkgs.nixlore.dev>
References: <33661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33661#issuecomment-611521418
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp if we consider socket-activated services, and changing listen adresses, we'd need to restart changed `.socket` units on activation.
