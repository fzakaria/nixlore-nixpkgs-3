From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] user/group assertion to not exceed the 32/16 character limit
Date: Mon, 12 Mar 2018 14:19:00 +0000
Message-ID: <36556.c372325360@nixpkgs.nixlore.dev>
In-Reply-To: <36556@nixpkgs.nixlore.dev>
References: <36556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36556#issuecomment-372325360
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it should be rather a warning then an `abort` because PPL might already be using it and for some reason it works for them.
