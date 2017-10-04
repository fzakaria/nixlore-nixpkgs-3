From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add deja-dup
Date: Wed, 04 Oct 2017 11:05:03 +0000
Message-ID: <29955.c334121814@nixpkgs.nixlore.dev>
In-Reply-To: <29955@nixpkgs.nixlore.dev>
References: <29955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29955#issuecomment-334121814
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try now. Dejà Dup, unlike most other GNOME apps does not seem to compile schemas. I had to add another step as a `postInstall` hook.
