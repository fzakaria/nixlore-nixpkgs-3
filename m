From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jekyll doesn't seem to work
Date: Thu, 10 Dec 2015 00:11:16 +0000
Message-ID: <11564.c163443123@nixpkgs.nixlore.dev>
In-Reply-To: <11564@nixpkgs.nixlore.dev>
References: <11564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11564#issuecomment-163443123
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v8 is what node uses anyhow, but node also comes with npm and a lot of other stuff. And yes, we all want packages to work after installing them, therefore the expression should depend on a javascript engine. :)
