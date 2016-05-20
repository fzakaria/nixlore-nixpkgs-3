From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Just strip everything by default, fully tested version :-)
Date: Fri, 20 May 2016 12:12:00 +0000
Message-ID: <15339.c220589527@nixpkgs.nixlore.dev>
In-Reply-To: <15339@nixpkgs.nixlore.dev>
References: <15339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15339#issuecomment-220589527
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I just pushed a fixup for the wrong `return` usage, and also added a null byte at the end of the file, because the input to stripAll should be null-terminated. Null-separated is not enough.

I wont be available this weekend, and the fix has not been tested. Feel free to use it or just wait till Monday for me to test it properly.

Thanks for looking into this anyway.
