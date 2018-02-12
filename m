From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Samba failing to start
Date: Mon, 12 Feb 2018 16:43:22 +0000
Message-ID: <34743.c364982946@nixpkgs.nixlore.dev>
In-Reply-To: <34743@nixpkgs.nixlore.dev>
References: <34743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34743#issuecomment-364982946
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the issue is with the option `name resolve order`. As soon as I comment this out it works again.
