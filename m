From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine: add initial pulseaudio support
Date: Fri, 25 Dec 2015 09:26:38 +0000
Message-ID: <11927.c167213756@nixpkgs.nixlore.dev>
In-Reply-To: <11927@nixpkgs.nixlore.dev>
References: <11927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11927#issuecomment-167213756
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgillich configure checks for pulse, finds it and enables it - i tested it on my machine ;)
it takes some time to build, but it's worth it - at least for me, as i can listen to music and play starcraft at the same time (on the same soundcard, that is) :D

oh, and btw the build only fails because of a timeout, so i probably didn't break anything (i did only test wine32 though)
