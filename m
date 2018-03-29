From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: printing hplip: - hp-toolbox (HP Device Manager) broken, needs pkg depends
Date: Thu, 29 Mar 2018 16:17:04 +0000
Message-ID: <37857.c377288962@nixpkgs.nixlore.dev>
In-Reply-To: <37857@nixpkgs.nixlore.dev>
References: <37857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37857#issuecomment-377288962
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicating current issue list here too:
- printer will refuse to print any "custom paper", which is available through GIMP menu for example.
- GIMP preview creates HUGE offset fields on some paper formats, however they are not printed
- Qt-based applications, such as Okular refuse to accept some paper types - which is very similar to this: https://forum.kde.org/viewtopic.php?f=289&t=136325
