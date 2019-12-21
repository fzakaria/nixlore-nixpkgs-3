From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird, thunderbird-bin: 68.3.0 -> 68.3.1
Date: Sat, 21 Dec 2019 03:55:19 +0000
Message-ID: <76118.c568149687@nixpkgs.nixlore.dev>
In-Reply-To: <76118@nixpkgs.nixlore.dev>
References: <76118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76118#issuecomment-568149687
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to re-evaluate whether the following dependencies are still necessary:

- libIDL (https://github.com/NixOS/nixpkgs/issues/39976)
- GConf
- libgnome
- libgnomeui
- gst-plugins-base (#39975) 
- gstreamer
- gtk2
