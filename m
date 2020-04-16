From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Build with VA-API but disable it by default
Date: Thu, 16 Apr 2020 10:41:38 +0000
Message-ID: <85253.c614569416@nixpkgs.nixlore.dev>
In-Reply-To: <85253@nixpkgs.nixlore.dev>
References: <85253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85253#issuecomment-614569416
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I'll try to run some more tests on `x86_64`, seems like this change is more complicated than anticipated. I also realized that I did only test this on systems where I tested VA-API before and it's properly supported. I'll try to test the following cases as well:
- Without any VA-API drivers
- With XWayland (doesn't work, depending on the driver)
- Optional: In a VM
