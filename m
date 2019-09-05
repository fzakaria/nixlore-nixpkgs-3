From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbguard: 0.7.4 -> 0.7.5
Date: Thu, 05 Sep 2019 15:41:55 +0000
Message-ID: <68080.c528430945@nixpkgs.nixlore.dev>
In-Reply-To: <68080@nixpkgs.nixlore.dev>
References: <68080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68080#issuecomment-528430945
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a somewhat unfortunate upgrade, because 0.7.4 had a useful and working GUI for allowing or denying a device, while 0.7.5 removed it entirely. https://github.com/USBGuard/usbguard/commit/bf3bb09edf491892617d35b55edec06f92d2743f says "the Qt applet will be maintained in a separate repository", but I do not see it in http://github.com/USBGuard.
