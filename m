From: "msuperdock" <msuperdock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brother HL-L2390 prints as if set to A4 when set to letter
Date: Mon, 28 Jan 2019 02:55:04 +0000
Message-ID: <53027.c457984318@nixpkgs.nixlore.dev>
In-Reply-To: <53027@nixpkgs.nixlore.dev>
References: <53027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53027#issuecomment-457984318
X-GitHub-Login: msuperdock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@waxlamp: Are you saying using `lpd -o media=letter` fixed the issue where the printer always prints as if the paper is A4? Even without the sed "hack" in my original post? (Wondering if your experience might have any insight into why my system doesn't seem to respond to the `media=letter` option.)
