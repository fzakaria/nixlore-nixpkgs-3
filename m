From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spyder: withPackages passthru for python console (closes #70986)
Date: Sat, 09 Nov 2019 08:43:58 +0000
Message-ID: <71989.c552079584@nixpkgs.nixlore.dev>
In-Reply-To: <71989@nixpkgs.nixlore.dev>
References: <71989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71989#issuecomment-552079584
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use it as a library to e.g. embed the `spyder` editor widget in another application, like CQ-editor.  (See issue #65830.)  That's why I've made spyder a python module in the first place.
