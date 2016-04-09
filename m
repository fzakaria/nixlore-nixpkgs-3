From: "Emm" <Emm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Connman systemd unit is incorrect
Date: Sat, 09 Apr 2016 12:45:19 +0000
Message-ID: <10314.c207786695@nixpkgs.nixlore.dev>
In-Reply-To: <10314@nixpkgs.nixlore.dev>
References: <10314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10314#issuecomment-207786695
X-GitHub-Login: Emm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it looks like remove iwifwifi from the list of kernel modules and using `hardware.enableAllFirmware` managed to solve my issue, closing this.
