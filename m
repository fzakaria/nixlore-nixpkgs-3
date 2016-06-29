From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `start display-manager' doesn't work while booting NixOS iso
Date: Wed, 29 Jun 2016 13:30:05 +0000
Message-ID: <16596.c229355770@nixpkgs.nixlore.dev>
In-Reply-To: <16596@nixpkgs.nixlore.dev>
References: <16596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16596#issuecomment-229355770
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `start` was recently removed, so it should be changed to use `systemctl start`.

Also probably worth auditing the manual for the same in other places...
