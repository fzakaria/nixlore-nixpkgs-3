From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-beta: fails to run due to missing libgtk-3.so.0
Date: Sun, 09 Jul 2017 11:01:34 +0000
Message-ID: <27241.c313913129@nixpkgs.nixlore.dev>
In-Reply-To: <27241@nixpkgs.nixlore.dev>
References: <27241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27241#issuecomment-313913129
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That version check doesn't seem to exist on 17.03 despite `-dev` and `-beta` versions being >= 59 so I'm guessing that change would need to be backported.
