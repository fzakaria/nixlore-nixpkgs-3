From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 13 Oct 2016 12:23:16 +0000
Message-ID: <16540.c253497901@nixpkgs.nixlore.dev>
In-Reply-To: <16540@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#issuecomment-253497901
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd probably even make a dedicated builder to wrap `plutil`, so you can feed it a dictionary somehow and get a plist on disk out of it. The possibilities are endless! Thanks for this work
