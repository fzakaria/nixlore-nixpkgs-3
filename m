From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stack overflow when trying to upgrade to 20.03
Date: Wed, 22 Apr 2020 16:08:35 +0000
Message-ID: <85767.c617874833@nixpkgs.nixlore.dev>
In-Reply-To: <85767@nixpkgs.nixlore.dev>
References: <85767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85767#issuecomment-617874833
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been able to track down my issue to a self import in a file (https://github.com/M-Gregoire/infrastructure/blob/a4161867bedebc812c07d8b278e23b3b99a88dbb/home/home.nix#L10)...

I'm not sure why this was never a problem until 20.03 but at least it's fixed now!

Thank you for the work put in the release :)
