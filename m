From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add updateScript passhru to packages hosted on GNOME servers
Date: Thu, 25 Apr 2019 11:30:03 +0000
Message-ID: <36150.c486634533@nixpkgs.nixlore.dev>
In-Reply-To: <36150@nixpkgs.nixlore.dev>
References: <36150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36150#issuecomment-486634533
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might make sense. We are generally avoiding writing a custom fetch functions, as they obscure where the file is coming from, but one could argue that `mirror://` already does the same.
