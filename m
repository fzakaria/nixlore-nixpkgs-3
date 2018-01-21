From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Configure aarch64 toolchain
Date: Sun, 21 Jan 2018 13:49:31 +0000
Message-ID: <34105.c359249775@nixpkgs.nixlore.dev>
In-Reply-To: <34105@nixpkgs.nixlore.dev>
References: <34105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34105#issuecomment-359249775
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I checked some time back that Arch Linux ARM applies a similar patch to Chromium but for some reason their patch didn't work for us. So this approach should be perfectly fine. Let me build-test this.
