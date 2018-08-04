From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vim appears no longer to be built with GUI
Date: Sat, 04 Aug 2018 03:54:04 +0000
Message-ID: <44440.c410421088@nixpkgs.nixlore.dev>
In-Reply-To: <44440@nixpkgs.nixlore.dev>
References: <44440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44440#issuecomment-410421088
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that that "`gui` parameter" has been renamed to `guiSupport`.

`vim_configurable.override {guiSupport = "gtk2";}` and `vim_configurable.override {guiSupport = "gtk3";}` both seem to have GUI support, but I'll leave this open unless it was intentional to drop GUI support from non-overridden `vim_configurable`.
