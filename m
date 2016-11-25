From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trackpoint stops working sporadically on Lenovo X1 Carbon
Date: Fri, 25 Nov 2016 07:43:41 +0000
Message-ID: <19022.c262897713@nixpkgs.nixlore.dev>
In-Reply-To: <19022@nixpkgs.nixlore.dev>
References: <19022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19022#issuecomment-262897713
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mikael-andersson sometimes trackpoints calibrate. If you apply constant pressure for instance for some time, the hardware could interpret it as its new origin. If you remove the pressure your pointer will jump into one direction until it recalibrate again. This often happens after suspend.
