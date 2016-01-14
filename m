From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm : boot.cleanTmpDir = true makes login impossible
Date: Thu, 14 Jan 2016 13:25:43 +0000
Message-ID: <12375.c171644066@nixpkgs.nixlore.dev>
In-Reply-To: <12375@nixpkgs.nixlore.dev>
References: <12375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12375#issuecomment-171644066
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please try to get `systemctl status display-manager` output (to check what daemons are running and to see log entries)?
