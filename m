From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add transcode package.
Date: Fri, 27 Jun 2014 09:38:59 +0000
Message-ID: <3052.c47325269@nixpkgs.nixlore.dev>
In-Reply-To: <3052@nixpkgs.nixlore.dev>
References: <3052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3052#issuecomment-47325269
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some other points I did for you:
- Split the commit message, max 80 chars
- Remove the name of the package from the description
- Use licenses.lgpl2Plus instead of a string
- Enabled parallel building
- Add spaces after { or [ and before } or ]

Thanks, closed via f5eb0f288377fd8e31
