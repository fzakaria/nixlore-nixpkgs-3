From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add AMDGPU-PRO driver
Date: Tue, 11 Oct 2016 17:38:03 +0000
Message-ID: <18861.c252988934@nixpkgs.nixlore.dev>
In-Reply-To: <18861@nixpkgs.nixlore.dev>
References: <18861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18861#issuecomment-252988934
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Sorry for the delay, I've been traveling.

Instead of disabling anything I just added guards for the missing xorg drivers.  At least you should get a working drm driver on i686 which will work with the kms xorg driver.  Also if amd decides to ship a 32-bit xorg driver in the future it should 'just work'.
