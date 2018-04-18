From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox configuration problem
Date: Wed, 18 Apr 2018 15:21:43 +0000
Message-ID: <37898.c382425266@nixpkgs.nixlore.dev>
In-Reply-To: <37898@nixpkgs.nixlore.dev>
References: <37898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37898#issuecomment-382425266
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried a few approaches that seemed natural to me, but I have failed to make `about:config` return update channel different from `default`, with telemetry setting force-on. Then I got busy with unrelated things, and out of ideas about changing the channel. Maybe I have missed something obvious, maybe even a piece of documentation.

If you have a bit of time, maybe you could find out what happens if you change the telemetry server (`127.0.0.254` sounds promising). Of course, if you manage to find how to change the update channel and what happens then, it would also be nice.
