From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Containers: private networking broken with linux 4.14 and systemd 238
Date: Mon, 02 Apr 2018 16:17:12 +0000
Message-ID: <38341.c377967559@nixpkgs.nixlore.dev>
In-Reply-To: <38341@nixpkgs.nixlore.dev>
References: <38341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38341#issuecomment-377967559
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, the current 18.03 branch downgraded systemd to 237 (mainly due to this), but the big 18.03 channel is still with systemd-238 ATM.
