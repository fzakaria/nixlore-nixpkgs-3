From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ring-gtk: cmake can't find libebook from evolution-data-server-3.20.5
Date: Sun, 14 Apr 2019 19:22:52 +0000
Message-ID: <22188.c483045413@nixpkgs.nixlore.dev>
In-Reply-To: <22188@nixpkgs.nixlore.dev>
References: <22188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22188#issuecomment-483045413
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure you have all the packages from `Requires` field in the pc file in buildInputs
