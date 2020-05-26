From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add ardour 6 and make it the default
Date: Tue, 26 May 2020 20:21:19 +0000
Message-ID: <88950.c634257802@nixpkgs.nixlore.dev>
In-Reply-To: <88950@nixpkgs.nixlore.dev>
References: <88950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88950#issuecomment-634257802
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks like you've missed libpulse-dev and libwebsockes-dev packages as dependency

@x42
pulseaudio is in there,and it claims to build with it. I don't have pulse installed,so have not tested. 

seems that in order to build with libwebsockets, you also need libuv (assuming that's what provides uv.h), but it only fails halfway trough the build.
Both are in now, thanks.
