From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Wed, 14 Mar 2018 03:08:00 +0000
Message-ID: <36881.c372889999@nixpkgs.nixlore.dev>
In-Reply-To: <36881@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372889999
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, okay, I take that point back. I didn't think anyone would be crazy enough to actually parse and generate PA socket protocol messages (and I'm pretty sure their format is unstable, but small subset would probably work). https://github.com/mscdex/paclient/blob/master/lib/client.js gives me chills, but I agree that this is better than the code in the vanilla `libpulse`. Let's all switch to that instead.

EDIT: The last sentence is a joke.
