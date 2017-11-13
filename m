From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt59: darwin compatibility
Date: Mon, 13 Nov 2017 15:02:06 +0000
Message-ID: <31570.c343945626@nixpkgs.nixlore.dev>
In-Reply-To: <31570@nixpkgs.nixlore.dev>
References: <31570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31570#issuecomment-343945626
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've moved the `-qt-harfbuzz` flag into a darwin guarded section where it should have been. These fixes shouldn't affect linux.
