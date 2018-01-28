From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus use incorrect file associations
Date: Sun, 28 Jan 2018 13:35:16 +0000
Message-ID: <34349.c361063478@nixpkgs.nixlore.dev>
In-Reply-To: <34349@nixpkgs.nixlore.dev>
References: <34349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34349#issuecomment-361063478
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

File associations tend to be non-deterministic for some reason. What is the contents of your `mimeapps.list`? Try running `gio info filename | grep content-type` or `xdg-mime query filetype` to see what file type the file is recognized as.
