From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: Expose less information to servers
Date: Thu, 06 Sep 2018 04:07:23 +0000
Message-ID: <45813.c418958145@nixpkgs.nixlore.dev>
In-Reply-To: <45813@nixpkgs.nixlore.dev>
References: <45813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45813#issuecomment-418958145
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could see this being an optional value but it being open to the user to customize. In a datacenter, pxebooting machines could declare some other options to the dhcp server for it to take some other action. But I agree with @xeji that the default shouldn't change.
