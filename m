From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg doesn't build on Darwin
Date: Fri, 27 Mar 2015 00:58:03 +0000
Message-ID: <7013.c86776800@nixpkgs.nixlore.dev>
In-Reply-To: <7013@nixpkgs.nixlore.dev>
References: <7013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7013#issuecomment-86776800
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just looking at the ffmpeg expression and it's terrifyingly big! Does it really need that many options? I appreciate the effort that went into mirroring the build configurations, but every new option adds exponential blowup to the number of possible states and it's basically impossible to ensure that all combinations work properly. Can't we just optimize for the handful of common cases and make sure it actually works properly on darwin?

What was your goal with making it that configurable?
