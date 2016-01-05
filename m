From: "geraldus" <geraldus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox hangs system
Date: Tue, 05 Jan 2016 14:44:14 +0000
Message-ID: <12108.c169019793@nixpkgs.nixlore.dev>
In-Reply-To: <12108@nixpkgs.nixlore.dev>
References: <12108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12108#issuecomment-169019793
X-GitHub-Login: geraldus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I've figured out that the real issue is **proprietary nvidia driver**!  I've rebuilt NixOS without nvidia drivers and now VirtualBox works fine!  Also this resolved another issue — now I can even login to any virtual tty 1-6!  So, the question is how to install proprietary driver correctly to make all things work as expected.
