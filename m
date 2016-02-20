From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Improve and standardize input methods
Date: Sat, 20 Feb 2016 12:02:30 +0000
Message-ID: <11254.c186578260@nixpkgs.nixlore.dev>
In-Reply-To: <11254@nixpkgs.nixlore.dev>
References: <11254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11254#issuecomment-186578260
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@laMudri `ibus-hangul` need some special setup to work.
1. add hangul to the ibus methods 
2. hit `alt+space` until hangul is active
3. hit `shift+space` to enable hangul mode

If you left click the hangul symbol in the systray, you should be able to change the shortcut for the hangul mode and other different settings. You can also launch the tool directly by running `ibus-setup-hangul`.
