From: "Fang-" <Fang-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blank screen after choosing NixOS on LiveCD
Date: Thu, 10 Dec 2020 14:05:18 +0000
Message-ID: <5829.c742541287@nixpkgs.nixlore.dev>
In-Reply-To: <5829@nixpkgs.nixlore.dev>
References: <5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5829#issuecomment-742541287
X-GitHub-Login: Fang-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a similar problem booting off a minimal live USB on a ThinkPad X1 gen 3. Selecting the default option in the bootloader would start up fine, but suddenly give a blank screen ~10 seconds after startup completed.

Booting with `nomodeset` worked perfectly though.
