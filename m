From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin packages get linked with two different copies of system framework, causing strange runtime errors
Date: Wed, 13 Jan 2016 05:03:28 +0000
Message-ID: <12346.c171168477@nixpkgs.nixlore.dev>
In-Reply-To: <12346@nixpkgs.nixlore.dev>
References: <12346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12346#issuecomment-171168477
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about putting the a `DYLD_LIBRARY_PATH` wrapper around the executable for now?
