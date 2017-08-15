From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.mpd: allow configuring playlist directory
Date: Tue, 15 Aug 2017 14:13:35 +0000
Message-ID: <28252.c322478432@nixpkgs.nixlore.dev>
In-Reply-To: <28252@nixpkgs.nixlore.dev>
References: <28252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28252#issuecomment-322478432
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@casey default values are evaluated & the result converted to a string for rendering, the purpose of `defaultText` is to short.circuit that by providing the desired display string directly, avoiding unnecessary/expensive work.
