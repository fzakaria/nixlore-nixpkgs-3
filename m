From: "99linesofcode" <99linesofcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtimed fails to set time zone
Date: Sat, 26 Oct 2024 12:10:51 +0000
Message-ID: <68489.c2439554894@nixpkgs.nixlore.dev>
In-Reply-To: <68489@nixpkgs.nixlore.dev>
References: <68489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-2439554894
X-GitHub-Login: 99linesofcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Jasper-Ben hi, since last reporting on this I've switched time zones and haven't been able to get it working either. I haven't spent much time debugging this yet. I've resorted to manually updating my timezone through `timedatectl` for the time being:

`sudo timedatectl set-timezone "Europe/Berlin"` in your case.
