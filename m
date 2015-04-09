From: "thomas-morgan" <thomas-morgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bbdb-vcard-export: new package
Date: Thu, 09 Apr 2015 05:52:14 +0000
Message-ID: <6870.c91122392@nixpkgs.nixlore.dev>
In-Reply-To: <6870@nixpkgs.nixlore.dev>
References: <6870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6870#issuecomment-91122392
X-GitHub-Login: thomas-morgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the comment and sorry for the delay.  If I understand correctly `emacs-packages.nix` is for packages in MELPA and `bbdb-vcard-export` is not in MELPA.  But `bbdb-vcard` is, and it can also export vCards (albeit with an incompatible interface).  Should I add that instead?
