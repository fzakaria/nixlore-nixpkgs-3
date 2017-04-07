From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom-sta fails to build in combination with grsecurity/Pax
Date: Fri, 07 Apr 2017 22:48:09 +0000
Message-ID: <24718.c292669807@nixpkgs.nixlore.dev>
In-Reply-To: <24718@nixpkgs.nixlore.dev>
References: <24718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24718#issuecomment-292669807
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have powerful hardware, you can experiment with disabling some of the PaX plugins (constification, &c).
