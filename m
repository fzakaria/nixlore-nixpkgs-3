From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: power management is not loaded in plasma 5
Date: Sat, 08 Apr 2017 12:39:54 +0000
Message-ID: <24563.c292715479@nixpkgs.nixlore.dev>
In-Reply-To: <24563@nixpkgs.nixlore.dev>
References: <24563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24563#issuecomment-292715479
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From System Settings, could you go to `Help > About System Settings > Libraries` and tell me which Frameworks and Qt versions are used? I do not understand why it says Qt 5.8 is an incompatible version, because you should be using Qt 5.8. 😕

Regarding the paths saved in configuration files: this has been a problem before, and it will continue to be a problem until either upstream stops doing bad things like that or we patch out every place in the source that does that. 🙄
