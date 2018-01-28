From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus use incorrect file associations
Date: Sun, 28 Jan 2018 15:01:12 +0000
Message-ID: <34349.c361069288@nixpkgs.nixlore.dev>
In-Reply-To: <34349@nixpkgs.nixlore.dev>
References: <34349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34349#issuecomment-361069288
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gio` is just part of `glib.dev` and it should not be needed (I think it should internally use the same glib functions as Nautilus).

What type do you see in the properties of the file in Nautilus?

Also maybe `#nautilus` can be more helpful.
