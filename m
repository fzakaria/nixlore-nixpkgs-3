From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Include the "cue" option to the pam_u2f.so invocation.
Date: Sun, 23 Sep 2018 17:12:14 +0000
Message-ID: <45905.c423831767@nixpkgs.nixlore.dev>
In-Reply-To: <45905@nixpkgs.nixlore.dev>
References: <45905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45905#issuecomment-423831767
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[I have extended the builtin u2f module](
https://gist.github.com/vlaci/80bebce47a8ac6770035d362b3d004e0) with an option to make such customization possible. In my oppinion it would be much more flexible to implement configuration options for passing arbitrary arguments to PAM modules.
