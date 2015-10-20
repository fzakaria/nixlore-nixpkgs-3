From: "cumber" <cumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dell XPS 13 9333 touchpad doesn't work on kernel 3.18
Date: Tue, 20 Oct 2015 22:41:06 +0000
Message-ID: <9133.c149723063@nixpkgs.nixlore.dev>
In-Reply-To: <9133@nixpkgs.nixlore.dev>
References: <9133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9133#issuecomment-149723063
X-GitHub-Login: cumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sorokin, did you ever find a solution?

I've just installed NixOS 15.09 on a Dell 9333, and the touchpad doesn't work for me either (completely undetected). Blacklisting i2c-hid (or i2c_hid) doesn't make a difference, nor does switching to kernel 4.2.3. If I force the kernel version back to 3.14 then it does work.
