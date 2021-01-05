From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Tue, 05 Jan 2021 13:45:04 +0000
Message-ID: <83434.c754645039@nixpkgs.nixlore.dev>
In-Reply-To: <83434@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#issuecomment-754645039
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you have services.gvfs.enable = true; enabled in you nixos config?

thanks, that worked.

i guess we can't include that config into packaging definition, but might need to add some readme or comment somewhere.
