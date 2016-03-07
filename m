From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest Splix version breaks printing on Samsung ML-2510
Date: Mon, 07 Mar 2016 16:54:59 +0000
Message-ID: <13734.c193343131@nixpkgs.nixlore.dev>
In-Reply-To: <13734@nixpkgs.nixlore.dev>
References: <13734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13734#issuecomment-193343131
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dang, I had hoped they wouldn't break older printers ... _sigh_. There are newer models, like the SCX-4500, only supported by current svn.
I guess neither of us is interested in diving into the code base to fix the ML-2510, so I propose reintroducing the svn version separately for the time being.
