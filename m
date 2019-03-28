From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Plasma5: Use upstream xsession/wayland-session files
Date: Thu, 28 Mar 2019 17:48:11 +0000
Message-ID: <56988.c477703129@nixpkgs.nixlore.dev>
In-Reply-To: <56988@nixpkgs.nixlore.dev>
References: <56988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56988#issuecomment-477703129
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil  It works but there's the breakages with upstream sessions noted by @hedning, @matklad, and I.

I don't really think it's a good idea to just leave autologin broken so we need something like https://github.com/NixOS/nixpkgs/pull/53843

Other things are:

1. Fix the NixOS test (noted in https://github.com/NixOS/nixpkgs/pull/56988#issuecomment-470698604)
2. Possibly write a test for the wayland session
3. adjust commit msg (https://github.com/NixOS/nixpkgs/pull/56988#issuecomment-470361894 https://github.com/NixOS/nixpkgs/pull/56988#issuecomment-477691245)
