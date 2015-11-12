From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkcast: init at 2015-03-13
Date: Thu, 12 Nov 2015 08:41:56 +0000
Message-ID: <10975.c156034704@nixpkgs.nixlore.dev>
In-Reply-To: <10975@nixpkgs.nixlore.dev>
References: <10975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10975#issuecomment-156034704
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works for me. 
![out](https://cloud.githubusercontent.com/assets/83842/11113961/26fdad2e-8921-11e5-9bc9-e7b0916b8632.gif)

However with chromium it works only if I have a single tab, but that seems to be a bug in mkcast. Do you really start it with a duration of `10000` seconds? That are almost three hours, so out.gif should contain meaningful content after that amount of time.
