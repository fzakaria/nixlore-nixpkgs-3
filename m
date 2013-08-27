From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gimp import pygtk error
Date: Tue, 27 Aug 2013 14:14:30 +0000
Message-ID: <223.c23339449@nixpkgs.nixlore.dev>
In-Reply-To: <223@nixpkgs.nixlore.dev>
References: <223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223#issuecomment-23339449
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see pth files in pygtk now.
wrap it with PYTHONPATH set to ${pygtk}/lib/${python.libPrefix}/site-packages seem work.
