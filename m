From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing IPv6 privacy extensions for undeclared interfaces
Date: Thu, 11 Apr 2019 19:02:20 +0000
Message-ID: <56306.c482254559@nixpkgs.nixlore.dev>
In-Reply-To: <56306@nixpkgs.nixlore.dev>
References: <56306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56306#issuecomment-482254559
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's smart: I didn't consider using udev. In my opinion EUI-64 addresses are just a terrible idea and should only be used for incoming connections but the existing option should be updated to configure that udev rule, though.
