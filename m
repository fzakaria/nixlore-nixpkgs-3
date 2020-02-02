From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Php not working with nginx
Date: Sun, 02 Feb 2020 12:47:52 +0000
Message-ID: <79081.c581132232@nixpkgs.nixlore.dev>
In-Reply-To: <79081@nixpkgs.nixlore.dev>
References: <79081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79081#issuecomment-581132232
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps I misread your configuration but I'm a bit surprised this works at all - as I understand it `fastcgi_pass` directive should not be allowed outside of a `location` block which AFAICT you don't specify anywhere. Could you perhaps post the full `nginx.conf` file the service definition generates?
