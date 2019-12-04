From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluez: 5.50 -> 5.52
Date: Wed, 04 Dec 2019 17:45:20 +0000
Message-ID: <74995.c561761290@nixpkgs.nixlore.dev>
In-Reply-To: <74995@nixpkgs.nixlore.dev>
References: <74995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74995#issuecomment-561761290
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I disabled `doCheck` again, I saw the midi and another test fail on a Windows WSL install, each in seperate runs. On my NixOS machine though all run fine. I think we should investigate this issue separately.
