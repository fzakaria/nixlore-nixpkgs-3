From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: 3.4.1 -> 3.5.0
Date: Sat, 06 Jan 2018 16:43:34 +0000
Message-ID: <33367.c355758961@nixpkgs.nixlore.dev>
In-Reply-To: <33367@nixpkgs.nixlore.dev>
References: <33367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33367#issuecomment-355758961
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i tried saying let pythonUserEnv = python.withPackages(ps: with ps; [ platformio ]) and then including that instead of the python deps and it failed to run

That's a pity, I thought that could work. How did it fail? With what error?
