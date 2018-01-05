From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teensyduino: "processing/app/Base.class" wrong size, unsupported Arduino version. Does not match Arduino 1.8.2
Date: Fri, 05 Jan 2018 22:56:27 +0000
Message-ID: <33147.c355688047@nixpkgs.nixlore.dev>
In-Reply-To: <33147@nixpkgs.nixlore.dev>
References: <33147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33147#issuecomment-355688047
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do you get `x11vnc` to connect to a display owned by a nixbld user? I couldn't get that to work.

But  since I didn't recall seeing this bug when I updated `arduino` to 1.8.2, I git bisected from 758864a040 to today's 17.09 and got this result:

`# first bad commit: [2f273bb123834d590159704331c3d6a864654419] openjdk: 8u144 -> 8u152`
