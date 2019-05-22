From: "TerryHu82" <TerryHu82@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dnsmasq service fails to start (is not allowed to own the service "uk.org.thekelleys.dnsmasq")
Date: Wed, 22 May 2019 08:26:09 +0000
Message-ID: <27504.c494705276@nixpkgs.nixlore.dev>
In-Reply-To: <27504@nixpkgs.nixlore.dev>
References: <27504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27504#issuecomment-494705276
X-GitHub-Login: TerryHu82
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, restarting dbus resolved the issue.
