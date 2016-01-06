From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE4 NetworkManager segmentation fault
Date: Wed, 06 Jan 2016 03:10:26 +0000
Message-ID: <12152.c169206639@nixpkgs.nixlore.dev>
In-Reply-To: <12152@nixpkgs.nixlore.dev>
References: <12152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12152#issuecomment-169206639
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know for sure if it's related, but I'd been seeing segfaults in connman, and was able to narrow it down to b2ac241e958c767c4d817e65c37802014499d7a4---revert that and see if it works for you?
