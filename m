From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd 227 Failing to unmount during shutdown / reboot
Date: Mon, 16 Nov 2015 14:31:18 +0000
Message-ID: <11059.c157048819@nixpkgs.nixlore.dev>
In-Reply-To: <11059@nixpkgs.nixlore.dev>
References: <11059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11059#issuecomment-157048819
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/systemd/systemd/issues/867
On Mon, Nov 16, 2015 at 6:28 AM William Kennington william@wkennington.com
wrote:

> It hangs but eventually reboots / powers off. I think there is some
> timeout of 1 minute 30 seconds or 3 minutes. This doesn't happen every
> shutdown, but happens frequently enough to be annoying. There is an
> upstream bug that seemed somewhat similar, ill track it down.
> On Mon, Nov 16, 2015 at 6:25 AM Eelco Dolstra notifications@github.com
> wrote:
> 
> > Does it hang or just fail to unmount?
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/issues/11059#issuecomment-157046144.
