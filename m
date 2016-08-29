From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: big \ many fonts stall the display manager (lightdm) and prevent login
Date: Mon, 29 Aug 2016 16:38:51 +0000
Message-ID: <18035.c243179059@nixpkgs.nixlore.dev>
In-Reply-To: <18035@nixpkgs.nixlore.dev>
References: <18035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18035#issuecomment-243179059
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@the-kenny Yeah. It was gone one minute and back the next. There was some irc discussions regarding how the font cache is built and some package changes... But I didn't follow up on the technical details and I haven't tested the proposed solution (as opposed to the _nix.useSandbox = true;_ workaround) or heard if it ever ended up in master so I can't close this just yet.

Since it happened in the unstable-small channel, very few people would have noticed it when it happened. So, in case this leaks to other channels, I'm keeping this open so if someone runs into this they'll know about the workaround at least.

@abbradar Is this still a thing in master?
