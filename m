From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us can't change pulseaudio sinks
Date: Fri, 14 Feb 2020 14:48:16 +0000
Message-ID: <80042.c586319405@nixpkgs.nixlore.dev>
In-Reply-To: <80042@nixpkgs.nixlore.dev>
References: <80042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80042#issuecomment-586319405
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is basically "works as intended" since you can specify the input/output in the app and then it tries to keep it that way per it's code

Edit: Meaning the code does what it should do and it's out of scope for nixpkgs
