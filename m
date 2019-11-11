From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spyder: withPackages passthru for python console (closes #70986)
Date: Mon, 11 Nov 2019 22:37:10 +0000
Message-ID: <71989.c552648605@nixpkgs.nixlore.dev>
In-Reply-To: <71989@nixpkgs.nixlore.dev>
References: <71989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71989#issuecomment-552648605
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding of 6e9743f is that it addresses the fact that IPython wouldn't start, but it doesn't address the need to be able to specify the packages that are available in that IPython session (which would be whatever the code you are working on requires).
