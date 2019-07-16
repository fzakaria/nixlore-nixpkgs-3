From: "codedmart" <codedmart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: printing hplip: - hp-toolbox (HP Device Manager) broken, needs pkg depends
Date: Tue, 16 Jul 2019 23:11:02 +0000
Message-ID: <37857.c512036383@nixpkgs.nixlore.dev>
In-Reply-To: <37857@nixpkgs.nixlore.dev>
References: <37857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37857#issuecomment-512036383
X-GitHub-Login: codedmart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cx405 When you say scanning is fixed do you see your scanner when running `scanimage -L`? I still don't see my scanner. I can get scanning to work if I run `simple-scan hpaio:/net/Officejet_Pro_8600?ip=192.168.2.20`. That seems less then ideal to have to pass the device uri each time. My user is part of the scanner group.
