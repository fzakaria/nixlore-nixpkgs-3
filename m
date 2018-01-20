From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 17.10 -> 17.40
Date: Sat, 20 Jan 2018 02:17:31 +0000
Message-ID: <33685.c359137457@nixpkgs.nixlore.dev>
In-Reply-To: <33685@nixpkgs.nixlore.dev>
References: <33685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33685#issuecomment-359137457
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndrewMorsillo I don't think it's exactly the same problem, because before my last change the xorg driver wouldn't even load.  If you have a desktop manager, you must have an xorg driver.  It sounds like it's crashing when it first uses GL.  Could you share your `uname -a`, `modinfo amdgpu`, and any logs that provide info about the crash?
