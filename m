From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd journal is no longer readable by users in "systemd-journal" group
Date: Sun, 06 Jul 2014 21:44:36 +0000
Message-ID: <2865.c48128046@nixpkgs.nixlore.dev>
In-Reply-To: <2865@nixpkgs.nixlore.dev>
References: <2865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2865#issuecomment-48128046
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens, thanks for the link! Looking at systemd git log, I think it will be fixed on our next systemd upgrade. Or we bring in upstream changes to SYSTEMD/tmpfiles.d/systemd.conf to our systemd 212 version.
