From: "Ambrevar" <Ambrevar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add the browser `next`
Date: Fri, 20 Sep 2019 06:20:27 +0000
Message-ID: <68453.c533423781@nixpkgs.nixlore.dev>
In-Reply-To: <68453@nixpkgs.nixlore.dev>
References: <68453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68453#issuecomment-533423781
X-GitHub-Login: Ambrevar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also use EXWM.

The only WM-related dependency is D-Bus, but since you can start Next
that's not your problem.

Next has an all-in-one Makefile that grabs Quicklisp and fetches the
deps for you.  You can type `make` and follow the instructions :)
Don't hesitate to come back to me if you need more help.
