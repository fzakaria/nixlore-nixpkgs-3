From: "Emm" <Emm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firmware-linux-nonfree has no `iwlwifi-ucode-6000-6.ucode`
Date: Tue, 03 Nov 2015 05:30:57 +0000
Message-ID: <10491.c153245734@nixpkgs.nixlore.dev>
In-Reply-To: <10491@nixpkgs.nixlore.dev>
References: <10491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10491#issuecomment-153245734
X-GitHub-Login: Emm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if it's due to this commit (haven't done a --upgrade since a week or two), but it now complains about not finding iwlwifi-ucode-6000-4.ucode, which breaks the wifi even more on my laptop.
