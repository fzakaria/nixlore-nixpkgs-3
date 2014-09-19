From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Boost Updates
Date: Fri, 19 Sep 2014 17:34:23 +0000
Message-ID: <4085.c56208943@nixpkgs.nixlore.dev>
In-Reply-To: <4085@nixpkgs.nixlore.dev>
References: <4085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4085#issuecomment-56208943
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti This isn't really surprising since I split boost into boost and boost.lib.
Anything actually needing to link against the libraries will fail now. It's just a matter of going and cleaning everything up.
