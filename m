From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synaptics: fix tapButtons setting
Date: Tue, 04 Nov 2014 10:01:26 +0000
Message-ID: <4823.c61617153@nixpkgs.nixlore.dev>
In-Reply-To: <4823@nixpkgs.nixlore.dev>
References: <4823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4823#issuecomment-61617153
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman Precisely, it breaks only when trying to disable taps. As for fingersMap and buttonsMap -- that was my change -- I was using different maps for fingers and buttons, so splitting them was more convenient for me.
