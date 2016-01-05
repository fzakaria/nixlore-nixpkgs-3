From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musescore: Segfault on startup
Date: Tue, 05 Jan 2016 11:27:55 +0000
Message-ID: <12138.c168976402@nixpkgs.nixlore.dev>
In-Reply-To: <12138@nixpkgs.nixlore.dev>
References: <12138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12138#issuecomment-168976402
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer: `services.xserver.videoDriver = "ati";` (and full reboot will be needed) It shouldn't be required to update the kernel, but it might depend on particular case.
