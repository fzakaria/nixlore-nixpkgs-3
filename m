From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/none: remove
Date: Thu, 02 Apr 2020 06:14:49 +0000
Message-ID: <84037.c607643158@nixpkgs.nixlore.dev>
In-Reply-To: <84037@nixpkgs.nixlore.dev>
References: <84037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84037#issuecomment-607643158
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested reverting the change and setting `defaultSession` to "none+xmonad" and it worked.
