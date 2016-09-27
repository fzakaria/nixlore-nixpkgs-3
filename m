From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] A couple of vulkan utilities
Date: Tue, 27 Sep 2016 03:05:33 +0000
Message-ID: <14404.c249754826@nixpkgs.nixlore.dev>
In-Reply-To: <14404@nixpkgs.nixlore.dev>
References: <14404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14404#issuecomment-249754826
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Allow i686 vulkan-loader (tested)
- Make shaderc linux-only
  
  #18940

It passes osx CI, but now fails on linux with a log that's truncated before anything useful.  Maybe just cherry-pick the shaderc change and see if that works?
