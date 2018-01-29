From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus use incorrect file associations
Date: Mon, 29 Jan 2018 02:06:18 +0000
Message-ID: <34349.c361120769@nixpkgs.nixlore.dev>
In-Reply-To: <34349@nixpkgs.nixlore.dev>
References: <34349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34349#issuecomment-361120769
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dywedir installing shared_mime_info seems to fix it ty. I leave the issue open as I am not sure what's the proper fix (make shared_mime_info a propagatedBuilInput of nautilus ?).
