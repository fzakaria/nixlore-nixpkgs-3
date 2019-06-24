From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcci-driver: init at 0.3.2
Date: Mon, 24 Jun 2019 11:15:41 +0000
Message-ID: <61387.r253348376@nixpkgs.nixlore.dev>
In-Reply-To: <61387@nixpkgs.nixlore.dev>
References: <61387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61387#pullrequestreview-253348376
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work for you?
I'm having the same issues as many of the others: https://gitlab.com/ddcci-driver-linux/ddcci-driver-linux/issues
I haven't tried the udev rules that people are proposing but doing `echo 'ddcci 0x37' | sudo tee /sys/bus/i2c/devices/i2c-<?>/new_device` doesn't seem to work for me.

I'm on Linux 5.1.8 with an HP ZR24w connected over an HDMI to DVI adapter and the Intel i915 driver.

Your packaging seems fine, though.
