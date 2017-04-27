From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mono: init at 4.8
Date: Thu, 27 Apr 2017 21:03:58 +0000
Message-ID: <25230.c297838905@nixpkgs.nixlore.dev>
In-Reply-To: <25230@nixpkgs.nixlore.dev>
References: <25230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25230#issuecomment-297838905
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, you know best! So perhaps adopt a strategy of one attribute per minor version in widespread use? So mono44, mono46, mono48, and a mono5?

I don't really get adding a separate derivation to avoid rebuilding dependencies. That's why we update packages 😄 So it seems weird to me, even if we decide to keep several versions, to keep around a 4.6.0 and a 4.6.2.
