From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE and PulseAudio Not Working
Date: Fri, 19 Dec 2014 06:03:34 +0000
Message-ID: <5180.c67601790@nixpkgs.nixlore.dev>
In-Reply-To: <5180@nixpkgs.nixlore.dev>
References: <5180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5180#issuecomment-67601790
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

f151f4c did fix the issue. It seems to have been broken again, most likely by 
b1123db79. Reverting it probably should fix everything but it will take some 
time to test.
