From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sounddevice: fixed portaudio library path
Date: Thu, 05 Jul 2018 23:28:39 +0000
Message-ID: <43083.r134848703@nixpkgs.nixlore.dev>
In-Reply-To: <43083@nixpkgs.nixlore.dev>
References: <43083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43083#pullrequestreview-134848703
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please update to 3.11 first, the code seems to have changed since 3.9: https://github.com/spatialaudio/python-sounddevice/blob/7d7e4f3f87f56012ef1338bd51f02085f08e1186/sounddevice.py#L66
