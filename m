From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 settings doesn't open anymore
Date: Fri, 14 Jun 2019 12:58:48 +0000
Message-ID: <63123.c502099618@nixpkgs.nixlore.dev>
In-Reply-To: <63123@nixpkgs.nixlore.dev>
References: <63123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63123#issuecomment-502099618
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is similar issue but this would not be fixed by that. We need to add mutter to `buildInputs` as well.
