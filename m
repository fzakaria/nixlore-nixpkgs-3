From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scikit-survival: init at 0.11
Date: Tue, 27 Apr 2021 08:20:47 +0000
Message-ID: <82410.c827416081@nixpkgs.nixlore.dev>
In-Reply-To: <82410@nixpkgs.nixlore.dev>
References: <82410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82410#issuecomment-827416081
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that pytest gets confused about the proper directory for the scikit-survival code, looks in /build/... for the cythonized files and doesn't find them, and then errors.

@drewrisinger thanks for sharing your fix, I'll try that :)

But isn't that a bigger issue that would need some more global fix in nixpkgs rather than a script to fix it per package? Or is it really package-specific? I mean, won't a lot of cythonized packages fail like this one in the future?
