From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simp_le build fails because of acme dependency
Date: Mon, 20 Feb 2017 14:22:50 +0000
Message-ID: <23008.c281091672@nixpkgs.nixlore.dev>
In-Reply-To: <23008@nixpkgs.nixlore.dev>
References: <23008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23008#issuecomment-281091672
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you just prevent simp_le from checking its dependency's version ? Won't that risk breaking in the future ?
