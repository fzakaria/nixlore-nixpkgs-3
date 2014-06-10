From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: upower -d reporting 0% battery
Date: Tue, 10 Jun 2014 12:41:28 +0000
Message-ID: <2884.c45607959@nixpkgs.nixlore.dev>
In-Reply-To: <2884@nixpkgs.nixlore.dev>
References: <2884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2884#issuecomment-45607959
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note we have packaged upower 0.99, perhaps you could try services.upower.package = upower_99; and see if it solves your problem.
