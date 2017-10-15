From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireless interface not showing up for ralink usb
Date: Sun, 15 Oct 2017 21:45:58 +0000
Message-ID: <30422.c336743954@nixpkgs.nixlore.dev>
In-Reply-To: <30422@nixpkgs.nixlore.dev>
References: <30422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30422#issuecomment-336743954
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, problem. Have you checked `dmesg` for errors regarding the device? If the firmware is being loaded you should see a log entry which looks like: `rt280: Loading firmware version ...` It may not say *rt2800* exactly. You can check your Arch Linux system for the exact log entry.
