From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bigbluebutton: init at 2.2.2
Date: Sat, 09 May 2020 03:05:48 +0000
Message-ID: <83072.c626095501@nixpkgs.nixlore.dev>
In-Reply-To: <83072@nixpkgs.nixlore.dev>
References: <83072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83072#issuecomment-626095501
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After digging a little bit about bbb (planning to use it in one of non-profits org) it seems there are so many configuration that need to be inserted as `option` in the `default.nix`.

and if it is similar to jitsi, do you think we need to move the folder into `nixpkgs/pkgs/applications/networking/instant-messengers/` ?
