From: "eramosr16" <eramosr16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel i915: *ERROR* failed to enable link training
Date: Sat, 26 Mar 2022 22:20:05 +0000
Message-ID: <36392.c1079785641@nixpkgs.nixlore.dev>
In-Reply-To: <36392@nixpkgs.nixlore.dev>
References: <36392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36392#issuecomment-1079785641
X-GitHub-Login: eramosr16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Guys I was able to overcome this installing the proprietary driver instead of the community one
> 
> This issue is about intel graphics which uses i915 module. Afaik Intel doesn't provide any proprietary drivers. Of course if you have another card you can use it to not see this issue.

Yeah, I understand and sorry for the lack of details in my first comment, like other people here I was having this very same error, my laptop had an Nvidia graphics card and the Intel chipset, looking for solutions to overcome this I tried installing the nvidia propietary driver replacing the default that came on the installation and that did the trick not sure what happened but my laptop is working properly, the error is gone.
