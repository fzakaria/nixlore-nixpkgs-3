From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable grub debug output by default
Date: Sat, 15 Jun 2019 11:34:50 +0000
Message-ID: <62905.c502358928@nixpkgs.nixlore.dev>
In-Reply-To: <62905@nixpkgs.nixlore.dev>
References: <62905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62905#issuecomment-502358928
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think most desktop users want a start without annoying messages. So i would not enable it by default, at least when `boot.plymouth.enable = true;`. But an option to enable it is useful.
