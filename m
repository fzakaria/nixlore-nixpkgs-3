From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Volume control with media keys not working for regular user account.
Date: Thu, 10 Aug 2017 22:36:27 +0000
Message-ID: <24297.c321692068@nixpkgs.nixlore.dev>
In-Reply-To: <24297@nixpkgs.nixlore.dev>
References: <24297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24297#issuecomment-321692068
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PulseAudio does complicate the situation: it requires that you connect as the same user that is running the PulseAudio server. I think `kbdat` commands run as root.
