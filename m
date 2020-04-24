From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tartube: init at 2.0.016
Date: Fri, 24 Apr 2020 19:20:02 +0000
Message-ID: <85948.c619196602@nixpkgs.nixlore.dev>
In-Reply-To: <85948@nixpkgs.nixlore.dev>
References: <85948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85948#issuecomment-619196602
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good to me, thank you! And just a heads up - looks like `gdk_pixbuf` needs to be swapped for `gdk-pixbuf` to make the CI check happy as it doesn't accept aliases.
