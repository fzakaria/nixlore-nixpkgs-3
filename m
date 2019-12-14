From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Undeprecate networking.useDHCP
Date: Sat, 14 Dec 2019 16:07:40 +0000
Message-ID: <75515.c565730240@nixpkgs.nixlore.dev>
In-Reply-To: <75515@nixpkgs.nixlore.dev>
References: <75515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75515#issuecomment-565730240
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember now I even have a setup with "wan0" and "lan0" interfaces (via udev rule), so even "e*" is not correct/enough.

Is there a way to match _real_ hardware interfaces?
