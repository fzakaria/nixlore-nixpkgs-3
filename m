From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [don't merge] icedtea7: Update from 2.4.7 -> 2.5.2
Date: Mon, 08 Sep 2014 12:21:59 +0000
Message-ID: <3923.c54809779@nixpkgs.nixlore.dev>
In-Reply-To: <3923@nixpkgs.nixlore.dev>
References: <3923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3923#issuecomment-54809779
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that this problem was known in #529 and the fix is there, but it has not been applied to master.
If I apply that commit ( e8b27175dbc4a0708cb6ab42bec7b9cb03c410cc ), the new icedtea will build just fine!
