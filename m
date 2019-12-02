From: "teal77" <teal77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: flutter
Date: Mon, 02 Dec 2019 16:52:03 +0000
Message-ID: <36759.c560481513@nixpkgs.nixlore.dev>
In-Reply-To: <36759@nixpkgs.nixlore.dev>
References: <36759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-560481513
X-GitHub-Login: teal77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I put it in my .profile and it worked.
But now it looks like flutters pub tries to download to its install dir's .pub-cache and fails because its read only.
