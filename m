From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Request ZFS/LUKS passwords via Plymouth
Date: Tue, 26 May 2020 16:43:09 +0000
Message-ID: <88789.c634141255@nixpkgs.nixlore.dev>
In-Reply-To: <88789@nixpkgs.nixlore.dev>
References: <88789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88789#issuecomment-634141255
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my system configuration: https://github.com/maxeaubrey/systems
`console.earlySetup` is enabled, but I just checked and with it disabled I still get no scaling in plymouth during boot, whether `DeviceScale` is set or not.
