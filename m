From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add ibus-qt and ibus-anthy.
Date: Thu, 12 Mar 2015 11:42:37 +0000
Message-ID: <6765.c78464998@nixpkgs.nixlore.dev>
In-Reply-To: <6765@nixpkgs.nixlore.dev>
References: <6765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6765#issuecomment-78464998
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So during the rename of ibus you removed the GIO_EXTRA_MODULES and XDG_DATA_DIRS. Why. This is going to slow down this PR merging.
