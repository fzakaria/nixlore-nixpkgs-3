From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu-pro no longer works on unstable
Date: Tue, 09 Jan 2018 03:37:02 +0000
Message-ID: <33619.c356170626@nixpkgs.nixlore.dev>
In-Reply-To: <33619@nixpkgs.nixlore.dev>
References: <33619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33619#issuecomment-356170626
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you got that right.  amdgpu is the new open source driver.  The amdgpu-pro kernel driver was basically just amd's development version of amdgpu, while they were working to get it merged into linux.  It's also confused by the fact that there are corresponding xorg drivers with the same names.

amdgpu was basically built for your GPU, so I would definitely use it over radeon.  I actually use it on an older R9 290 without any major problems.
