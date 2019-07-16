From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protontricks: init at 1.2.3
Date: Tue, 16 Jul 2019 00:33:07 +0000
Message-ID: <64705.c511618461@nixpkgs.nixlore.dev>
In-Reply-To: <64705@nixpkgs.nixlore.dev>
References: <64705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64705#issuecomment-511618461
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Matoking Thanks for taking a look at this. I just built `protontricks` against your [appinfo_parse](https://github.com/Matoking/protontricks/tree/appinfo_parse) branch and was able to launch the program and select a game, but now I get a slightly different error:
```
~> protontricks --gui
protontricks (ERROR): Could not find Proton's App ID from appinfo.vdf
protontricks (ERROR): Active Proton installation could not be found automatically.
Proton installation could not be found!
```
Any ideas?
