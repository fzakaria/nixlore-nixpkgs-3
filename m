From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: 0.86.4 -> 0.87.1
Date: Thu, 21 Feb 2019 06:40:13 +0000
Message-ID: <55383.c465880754@nixpkgs.nixlore.dev>
In-Reply-To: <55383@nixpkgs.nixlore.dev>
References: <55383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55383#issuecomment-465880754
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. Maybe `parse-requirements.py` will have to be rewritten.
However, the only way I can think of how your error can occur is by *manually* adding `camera.zoneminder` to `extraComponents`.
