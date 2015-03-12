From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add ibus-qt and ibus-anthy.
Date: Thu, 12 Mar 2015 11:58:15 +0000
Message-ID: <6765.c78466805@nixpkgs.nixlore.dev>
In-Reply-To: <6765@nixpkgs.nixlore.dev>
References: <6765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6765#issuecomment-78466805
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't see any changes in the ibus derivation, github says "File renamed without changes".  There is another wrapProgram call in ibus-anthy without GIO_EXTRA_MODULES and XDG_DATA_DIRS though.
