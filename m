From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm : boot.cleanTmpDir = true makes login impossible
Date: Sat, 16 Jan 2016 18:20:59 +0000
Message-ID: <12375.c172241977@nixpkgs.nixlore.dev>
In-Reply-To: <12375@nixpkgs.nixlore.dev>
References: <12375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12375#issuecomment-172241977
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Funny that I also have this option enabled but I haven't had such problems -- but of course problems like this are very random in nature. I agree that cleaning `/tmp` on shutdown sounds more reasonable, too. I see that we use `systemd-tmpfiles` to clean `/tmp` -- it may have flags or hooks to specify cleaning at special moments in time. Who can we ping for `systemd` expertise?
