From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: MetadataCheck related build failures
Date: Sun, 27 Dec 2026 13:21:49 +0000
Message-ID: <608011.c8121316263@nixpkgs.nixlore.dev>
In-Reply-To: <608011@nixpkgs.nixlore.dev>
References: <608011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608011#issuecomment-8121316263
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Executing pythonMetadataCheckPhase
>> No package metadata was found for usbtmc

> @bjornfor you want pname = "python-usbtmc"; here to match setup.cfg

In that case, I think the error message is really misleading. Why not say what the problem is and how to fix it rather than "No package metadata was found for usbtmc"?

Something like "Expected to find metadata for pname FOO, but found BAR"?
