From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium fontconfig tries to read /etc/fonts/fonts.conf and fails
Date: Mon, 24 Nov 2014 14:23:41 +0000
Message-ID: <5050.c64199986@nixpkgs.nixlore.dev>
In-Reply-To: <5050@nixpkgs.nixlore.dev>
References: <5050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5050#issuecomment-64199986
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the xml:space by hand and will keep fonts.conf that way until the change hits 14.04. Happy to see that the fix is nearly there. What build problem are you referring to?
