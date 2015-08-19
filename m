From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove PKG_CONFIG_PATH from profileRelativeEnvVars
Date: Wed, 19 Aug 2015 20:21:05 +0000
Message-ID: <9339.c132769406@nixpkgs.nixlore.dev>
In-Reply-To: <9339@nixpkgs.nixlore.dev>
References: <9339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9339#issuecomment-132769406
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor libraries or dev stuff are not supposed to be in your profile. Pretty sure a lot of libs you put in your profile just don't work. So it's already like this, removing PKG_CONFIG_PATH defines even better that libs shouldn't be installed in the profile.

And this PR does not prevent you from setting that PKG_CONFIG_PATH variable manually again.
