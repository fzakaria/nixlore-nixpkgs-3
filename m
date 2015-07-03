From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS: Make it possible to disable running resolvconf in an activation script.
Date: Fri, 03 Jul 2015 16:33:54 +0000
Message-ID: <8606.c118388531@nixpkgs.nixlore.dev>
In-Reply-To: <8606@nixpkgs.nixlore.dev>
References: <8606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8606#issuecomment-118388531
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this was the original behavior. The benefit now is that even when resolved is disabled, the user can still force not running resolvconf (originally resolvconf was run iff resolved was disabled).
