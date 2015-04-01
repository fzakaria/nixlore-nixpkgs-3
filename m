From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-smalltalk: optional emacs support
Date: Wed, 01 Apr 2015 12:39:56 +0000
Message-ID: <7119.c88464589@nixpkgs.nixlore.dev>
In-Reply-To: <7119@nixpkgs.nixlore.dev>
References: <7119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7119#issuecomment-88464589
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't use `config` for package-specific options please. I could understand `config.emacsSupport`, but not `config.gnu-smalltalk`.
