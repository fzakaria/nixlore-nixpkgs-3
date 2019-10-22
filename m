From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5ct fails to compile on master
Date: Tue, 22 Oct 2019 09:43:46 +0000
Message-ID: <71463.c544884026@nixpkgs.nixlore.dev>
In-Reply-To: <71463@nixpkgs.nixlore.dev>
References: <71463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71463#issuecomment-544884026
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it's been building for me, checked if I was sitting on any changes and while the commit message doesn't indicate that it fixes anything (eep), it does seem to fix this issue: 83709b0e476702bc39e8c146a11547df56406632

Don't remember enough details to justify it fully offhand (again d'oh for not writing it down at the time hehe) but hopefully this helps work towards a suitable resolution :).
