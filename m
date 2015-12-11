From: "nicorikken" <nicorikken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loadlocale.c LC_COLLATE error on Fedora 23
Date: Fri, 11 Dec 2015 12:35:28 +0000
Message-ID: <11631.c163927885@nixpkgs.nixlore.dev>
In-Reply-To: <11631@nixpkgs.nixlore.dev>
References: <11631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11631#issuecomment-163927885
X-GitHub-Login: nicorikken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, that was embarrassingly easy: `sudo dnf upgrade glibc`
